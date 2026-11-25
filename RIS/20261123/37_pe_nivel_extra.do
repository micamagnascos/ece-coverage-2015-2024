*37 PRIMERA ETAPA POR NIVEL: SALA CUNA (0-2 AÑOS) Y JARDIN (3-4 AÑOS)
* NUEVO (preparado 22/11/2026). Mismo modelo que el 03, pero la tasa de matricula se calcula por separado para cada nivel
* Edad = año - año de nacimiento (edad de calendario), igual que la ventana de n_hijos_menor5 (0 a 4)
*   sala cuna: 0, 1 y 2 años  |  jardin: 3 y 4 años  (los mismos niños de 0 a 4 de la primera etapa y de la muestra de madres)
* Pregunta: el salto en matricula cuando abre el jardin, ¿viene de sala cuna o de jardin?
* Usa la base niño-año del 11 (rapido)

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_pe_nivel_extra.txt", text replace


*1. BASE NIÑO-AÑO
use run_alu_inn anio anio_nac_hijo matriculado g1 rel_t1 muestra_t1 id_uv_2024 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_v60.dta", clear
keep if muestra_t1 == 1
* un niño puede tener dos registros el mismo año (dos matriculas): queda una fila, con 1 si alguna esta matriculada
gduplicates report run_alu_inn anio
gcollapse (max) matriculado (firstnm) anio_nac_hijo g1 rel_t1 id_uv_2024, by(run_alu_inn anio)

gen edad = anio - anio_nac_hijo
* REVISAR: solo 0 a 4
tab edad
gen nivel = ""
replace nivel = "salacuna" if inrange(edad, 0, 2)
replace nivel = "jardin" if inrange(edad, 3, 4)
* REVISAR: ningun niño sin nivel (debe dar 0)
count if nivel == ""
* REVISAR Y ANOTAR: % matriculado por edad y por nivel (sala cuna mas bajo que jardin)
tab edad matriculado, row nofreq
tab nivel matriculado, row nofreq


*2. TASA POR UV, AÑO Y NIVEL
gcollapse (mean) tasa_matricula = matriculado (count) n_ninos = matriculado (firstnm) g1 rel_t1, by(id_uv_2024 anio nivel)
gen nunca_tratada = (g1 == 0)
count
tab nivel
save "$muestra/pe_nivel_extra_uv.dta", replace

*TENDENCIAS POR AÑO, COHORTE Y NIVEL (nivel previo para leer el efecto)
preserve
gen matr = tasa_matricula * n_ninos
gcollapse (sum) matr n_ninos (count) n_uv = n_ninos, by(nivel anio g1)
save "$est/tend_pe_nivel_extra.dta", replace
restore


*DUMMIES DE EVENTO (igual que el 03)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)


*ESTIMACIONES (igual que el 03: ponderado por niños, sin covariables)
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_pe_nivel_extra.dta", replace

*SALA CUNA (0-2)
quietly sum tasa_matricula if nunca_tratada == 1 & nivel == "salacuna" [aw= n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if nivel == "salacuna" [aw= n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_salacuna tasa_matricula `m0w'
guardarV pe_salacuna_tasa_matricula

*JARDIN (3-4)
quietly sum tasa_matricula if nunca_tratada == 1 & nivel == "jardin" [aw= n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if nivel == "jardin" [aw= n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_jardin tasa_matricula `m0w'
guardarV pe_jardin_tasa_matricula

postclose pf


use "$est/coefs_pe_nivel_extra.dta", clear
* REVISAR: N y n_uv de cada nivel (n_uv cerca de 4.400 en los dos)
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_pe_nivel_extra tasa_matricula sa_w_salacuna
grafico coefs_pe_nivel_extra tasa_matricula sa_w_jardin

log close
