*36 PRIMERA ETAPA EN LAS MADRES DE LA MUESTRA LABORAL
* NUEVO (preparado 22/11/2026). Pedido del profesor: primera etapa sobre las MISMAS madres que empleo e ingreso (02)
* Resultado por madre-año: alguno_matric = 1 si la madre tiene al menos un hijo matriculado ese año, 0 si no
*   (0 tambien si ese año no tiene hijo de 0 a 4: igual que en el 02, la madre sigue en la muestra)
* Resultado UV-año: tasa_madres_matric = % de madres de la muestra laboral de la UV con algun hijo matriculado
* Mismo modelo que el 02: ponderado por n_mujeres, controla edad promedio. Sirve para el LATE (empleo / esta primera etapa)

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_pe_madres_extra.txt", text replace


*1. MATRICULA POR MADRE-AÑO (base de primera etapa por niño, que ya trae el rut de la madre)
use rut_inn run_alu_inn anio matriculado using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_v60.dta", clear
* un niño puede tener dos registros el mismo año: se queda con 1 si alguno esta matriculado
gcollapse (max) matriculado, by(rut_inn run_alu_inn anio)
gcollapse (max) alguno_matric = matriculado (count) n_hijos04 = matriculado, by(rut_inn anio)
* REVISAR: hijos de 0 a 4 por madre-año (casi todas 1 o 2)
tab n_hijos04
tempfile mat_madre
save `mat_madre'


*2. MUESTRA LABORAL (igual que el 02 corregido)
pq use rut_inn anio id_uv_2024 g1 muestra_t1 rel_t1 per_edad using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear
keep if muestra_t1 == 1
count

merge m:1 rut_inn anio using `mat_madre', keep(master match)
* REVISAR: _merge == 1 son madre-años sin hijo de 0 a 4 en la base de primera etapa
tab _merge
drop _merge
gen tiene_h04 = (n_hijos04 > 0 & !missing(n_hijos04))
replace alguno_matric = 0 if missing(alguno_matric)

* REVISAR Y ANOTAR: % de madre-años con hijo de 0 a 4 (en el 25 era 62% en 2014 y 35% en 2024)
tab anio tiene_h04, row nofreq
* REVISAR Y ANOTAR: % con algun hijo matriculado, en todas y solo entre las que tienen hijo de 0 a 4
tab anio alguno_matric, row nofreq
tab anio alguno_matric if tiene_h04 == 1, row nofreq
* REVISAR: no puede haber matriculadas sin hijo de 0 a 4 (debe dar 0)
count if alguno_matric == 1 & tiene_h04 == 0

gen uno = 1


*3. COLAPSO A UV-AÑO
gcollapse (mean) tasa_madres_matric = alguno_matric tiene_h04 per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
count
gunique id_uv_2024
* REVISAR: n_mujeres debe ser igual al de lab_corregido_uv (misma muestra del 02)
sum n_mujeres
save "$muestra/pe_madres_extra_uv.dta", replace

gen nunca_tratada = (g1 == 0)

*TENDENCIAS POR AÑO Y COHORTE (nivel previo para leer el efecto)
preserve
gen madres_matric = tasa_madres_matric * n_mujeres
gen n_h04 = tiene_h04 * n_mujeres
gcollapse (sum) madres_matric n_h04 n_mujeres (count) n_uv = n_mujeres, by(anio g1)
save "$est/tend_pe_madres_extra.dta", replace
restore


*DUMMIES DE EVENTO
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)


*ESTIMACION (igual que empleo en el 02)
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_pe_madres_extra.dta", replace

quietly sum tasa_madres_matric if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tasa_madres_matric d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w tasa_madres_matric `m0w'
guardarV pe_madres_tasa_madres_matric

postclose pf


use "$est/coefs_pe_madres_extra.dta", clear
* REVISAR: N y n_uv iguales a los de empleo en el 02 (46.427 y 4.448)
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_pe_madres_extra tasa_madres_matric sa_w

log close
