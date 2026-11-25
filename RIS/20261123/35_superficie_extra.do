*35 HETEROGENEIDAD POR SUPERFICIE DE LA UV (grande vs chica en km2)
* NUEVO (preparado 22/11/2026). Reemplaza la heterogeneidad por poblacion (uv_tamano) del 02, 03 y 01
* Pregunta: en UV grandes (rurales) el jardin queda lejos de muchas familias, ¿el efecto se diluye?
* grande_sup = 1 si la UV esta sobre la mediana de superficie de las UV de la muestra (muestra_t1 == 1). Local: 2,58 km2
* Necesita uv_superficie.dta (codigo UV y km2, solo geografia) en la carpeta cobertura
* Usa bases UV-año que ya guardaron el 03, el 02 y el 01 corregidos (rapido). Mismos modelos de siempre

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
global cob "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\cobertura"
capture log close
log using "$est/log_superficie_extra.txt", text replace


*1. CLASIFICACION GRANDE / CHICA (fija para todos los outcomes)
use t_id_uv_ca anio g1 muestra_t1 using "$cob/base_cobertura_cp.dta", clear
keep if anio == 2014 & muestra_t1 == 1
rename t_id_uv_ca id_uv_2024
merge 1:1 id_uv_2024 using "$cob/uv_superficie.dta", keep(master match)
* REVISAR: todas _merge == 3
tab _merge
drop _merge
sum superficie_km2, detail
gen grande_sup = (superficie_km2 > r(p50)) if !missing(superficie_km2)
gen trat = (g1 > 0)
* REVISAR Y ANOTAR: tratadas en cada grupo (local: 182 chicas, 137 grandes; control 2.065 chicas, 2.109 grandes)
tab grande_sup trat, m
tabstat superficie_km2, by(grande_sup) stat(p50 min max n)
keep id_uv_2024 grande_sup superficie_km2
save "$muestra/uv_superficie_grupo.dta", replace


capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_sup_extra.dta", replace


*2. MATRICULA (igual que el 03)
use "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_uv_v60.dta", clear
keep if muestra_t1 == 1
merge m:1 id_uv_2024 using "$muestra/uv_superficie_grupo.dta", keep(master match)
* REVISAR: casi todas _merge == 3
tab _merge
drop _merge
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)

quietly sum tasa_matricula if nunca_tratada == 1 & grande_sup == 1 [aw= n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if grande_sup == 1 [aw= n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_supg tasa_matricula `m0w'
guardarV sup_g_tasa_matricula

quietly sum tasa_matricula if nunca_tratada == 1 & grande_sup == 0 [aw= n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if grande_sup == 0 [aw= n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_supc tasa_matricula `m0w'
guardarV sup_c_tasa_matricula


*3. EMPLEO E INGRESO CON CEROS (igual que el 02)
use "$muestra/lab_corregido_uv.dta", clear
merge m:1 id_uv_2024 using "$muestra/uv_superficie_grupo.dta", keep(master match)
tab _merge
drop _merge
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin
tab rel_t1_bin, gen(d)

quietly sum empleo_formal if nunca_tratada == 1 & grande_sup == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grande_sup == 1 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_supg empleo_formal `m0w'
guardarV sup_g_empleo_formal

quietly sum empleo_formal if nunca_tratada == 1 & grande_sup == 0 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grande_sup == 0 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_supc empleo_formal `m0w'
guardarV sup_c_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 & grande_sup == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grande_sup == 1 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_supg ingreso_real `m0w'
guardarV sup_g_ingreso_real

quietly sum ingreso_real if nunca_tratada == 1 & grande_sup == 0 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grande_sup == 0 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_supc ingreso_real `m0w'
guardarV sup_c_ingreso_real


*4. TUVO HIJO (igual que el 01)
use "$muestra/fert_corregido_uv.dta", clear
merge m:1 id_uv_2024 using "$muestra/uv_superficie_grupo.dta", keep(master match)
tab _merge
drop _merge
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin
tab rel_t1_bin, gen(d)

quietly sum tuvo_hijo if nunca_tratada == 1 & grande_sup == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grande_sup == 1 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_supg tuvo_hijo `m0w'
guardarV sup_g_tuvo_hijo

quietly sum tuvo_hijo if nunca_tratada == 1 & grande_sup == 0 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grande_sup == 0 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_supc tuvo_hijo `m0w'
guardarV sup_c_tuvo_hijo

postclose pf


use "$est/coefs_sup_extra.dta", clear
* REVISAR: 8 modelos; n_uv de grande + chica = total de cada outcome
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_sup_extra tasa_matricula sa_w_supg
grafico coefs_sup_extra tasa_matricula sa_w_supc
grafico coefs_sup_extra empleo_formal sa_w_supg
grafico coefs_sup_extra empleo_formal sa_w_supc

log close
