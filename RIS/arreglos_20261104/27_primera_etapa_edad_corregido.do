*27 PRIMERA ETAPA POR EDAD DEL NIÑO (0 a 4) - HIJOS DE MADRES V60 -- 11/11/2026
*PARA EL FUTURO (paper): NO va en la sesion RIS de los *_corregido.do. No esta en el plan ni en el 26
*Misma estimacion del 03 (SA ponderado), pero la tasa de matricula se calcula por separado para cada edad
*Responde: el salto en matricula cuando abre el jardin, ¿viene de alguna edad en especial?
*Usa la base nino-año del 11. Liviano

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_pe_edad_corregido.txt", text replace

*BASE NIÑO AÑO
use run_alu_inn anio anio_nac_hijo matriculado g1 rel_t1 muestra_t1 id_uv_2024 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_v60.dta", clear
keep if muestra_t1 == 1
gduplicates drop run_alu_inn anio, force
gen edad = anio - anio_nac_hijo
* REVISAR: solo 0 a 4
tab edad

*TASA POR UV, AÑO Y EDAD
gcollapse (mean) tasa_matricula = matriculado (count) n_ninos = matriculado (firstnm) g1 rel_t1, by(id_uv_2024 anio edad)
gen nunca_tratada = (g1 == 0)
* REVISAR: media de matricula por edad (deberia subir con la edad)
tabstat tasa_matricula [aw = n_ninos], by(edad) stat(mean n)

*DUMMIES DE EVENTO (igual que el 03)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 filas, la fila 5 tiene que ser -1
tab rel_t1_bin, gen(d)

capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_pe_edad_corregido.dta", replace

*EDAD 0
quietly sum tasa_matricula if nunca_tratada == 1 & edad == 0 [aw = n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if edad == 0 [aw = n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_e0 tasa_matricula `m0w'

*EDAD 1
quietly sum tasa_matricula if nunca_tratada == 1 & edad == 1 [aw = n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if edad == 1 [aw = n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_e1 tasa_matricula `m0w'

*EDAD 2
quietly sum tasa_matricula if nunca_tratada == 1 & edad == 2 [aw = n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if edad == 2 [aw = n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_e2 tasa_matricula `m0w'

*EDAD 3
quietly sum tasa_matricula if nunca_tratada == 1 & edad == 3 [aw = n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if edad == 3 [aw = n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_e3 tasa_matricula `m0w'

*EDAD 4
quietly sum tasa_matricula if nunca_tratada == 1 & edad == 4 [aw = n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if edad == 4 [aw = n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_e4 tasa_matricula `m0w'

postclose pf

use "$est/coefs_pe_edad_corregido.dta", clear
export delimited using "$est/coefs_pe_edad_corregido.csv", replace
list modelo k b se N n_uv media_ctr if k >= -1, sepby(modelo)

log close
