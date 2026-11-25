* 08b EFECTO FIJO MUJER, UV FIJA (ITT) FERTILIDAD, MUJERES 18-35 EN 2014
* VERSION CORREGIDA (preparada 06/11/2026). Parte de 08b_ef_mujer_fert.do (RIS 02/11). Cambios: buscar CAMBIO
* Resumen de cambios:
*   - ERRORES 04/11 arreglados: gen double uv_fija; nac_acum por grupo de hijos (if y medias)
*   - es_madre (acumulada)
*   - descriptivas de esta muestra: mujeres por cohorte y año, y % que ya no vive en su UV fija
* OJO: son 12 regresiones con efecto fijo de mujer (horas). Correr en su propia sesion de Stata


clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
* CAMBIO 1: log nuevo
log using "$est/log_indm_fert_corregido.txt", text replace


pq use rut_inn anio id_uv_2024 tuvo_hijo nac_acum hijos_pre2014 per_edad g1 muestra_t1 rel_t1 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\bases_muestra/muestra_fertilidad_v60.parquet", clear


*dejamos la muestra buena
bys rut_inn (anio): gen edad14 = per_edad[1] - (anio[1]-2014)
keep if inrange(edad14, 18, 35)
duplicates drop rut_inn anio, force
*submuestra segun hijos antes de 2014
gen grupo_h = min(hijos_pre2014, 2)

* CAMBIO 2: es madre = 1 si tiene algun hijo (antes de 2014 o desde que aparece)
gen es_madre = (hijos_pre2014 + nac_acum > 0) if !missing(hijos_pre2014, nac_acum)


*UV FIJA
gen sin_uv = missing(id_uv_2024, muestra_t1)
sort rut_inn sin_uv anio
* CAMBIO 3 (ERROR 04/11): gen double. En float se pierden digitos del codigo y se juntan UV distintas en el cluster
by rut_inn: gen double uv_fija = id_uv_2024[1]
by rut_inn: gen g1_f = g1[1]
by rut_inn: gen muestra_f = muestra_t1[1]
by rut_inn: gen anio_ent = anio[1]
gen pre_f = (g1_f ==0 | anio_ent < g1_f)
tab muestra_f pre_f, m
keep if muestra_f == 1 & pre_f == 1
* REVISAR: debe dar cerca de 4.400, no 1.600
gunique uv_fija

* CAMBIO 4: 1 si ese año la mujer vive en una UV distinta a su UV fija. Va ANTES de reemplazar la UV
gen fuera_uv = (id_uv_2024 != uv_fija) if !missing(id_uv_2024)
replace id_uv_2024 = uv_fija


*PANEL BALANCEADO
bys rut_inn: gen n_anios = _N
gen bal = (anio_ent == 2014 & n_anios == 11)
tab g1_f bal if anio == 2014, row


*EVENTO SEGUN FIJA
gen nunca_f = (g1_f == 0)
gen rel_f = anio - g1_f if g1_f > 0
gen rel_t1_bin = rel_f
replace rel_t1_bin = -5 if rel_f < -5
replace rel_t1_bin = -1 if missing(rel_f)
tab rel_t1_bin
tab g1_f rel_f
tab rel_t1_bin, gen(d)
count if missing(d1)
tab grupo_h


* CAMBIO 5: DESCRIPTIVAS DE ESTA MUESTRA, por cohorte (g1_f, 0 = control), año y balanceada. k = anio - g1_f
preserve
gen uno = 1
bys rut_inn (anio): gen entra = (_n == 1)
gcollapse (sum) n_mujeres = uno n_nac = tuvo_hijo n_entran = entra (mean) fuera_uv tuvo_hijo es_madre nac_acum per_edad, by(g1_f anio bal)
save "$est/desc_indm_fert_corregido.dta", replace
restore



* ESTIMACIONES
* CAMBIO 6: un solo archivo de coeficientes (antes eran dos). Modelos: sa_indm, sa_indm_bal, sa_indm_h0, h1, h2
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_indm_fert_corregido.dta", replace

*tasa de natalidad
quietly sum tuvo_hijo if nunca_f == 1
local m0 = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm tuvo_hijo `m0'
guardarV indm_fert_tuvo_hijo

*nacimientos acumulados
quietly sum nac_acum if nunca_f == 1
local m0 = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm nac_acum `m0'
guardarV indm_fert_nac_acum

* CAMBIO 7: es madre
quietly sum es_madre if nunca_f == 1
local m0 = r(mean)
eventstudyinteract es_madre d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm es_madre `m0'
guardarV indm_fert_es_madre


*BALANCEADO
* CAMBIO 8: nombre de modelo sa_indm_bal (antes el "bal" iba en el nombre del outcome)
quietly sum tuvo_hijo if nunca_f == 1 & bal == 1
local m0 = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if bal == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_bal tuvo_hijo `m0'
guardarV indm_fert_bal_tuvo_hijo

quietly sum nac_acum if nunca_f == 1 & bal == 1
local m0 = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15 if bal == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_bal nac_acum `m0'
guardarV indm_fert_bal_nac_acum

quietly sum es_madre if nunca_f == 1 & bal == 1
local m0 = r(mean)
eventstudyinteract es_madre d1-d4 d6-d15 if bal == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_bal es_madre `m0'
guardarV indm_fert_bal_es_madre


*SUBMUESTRAS segun hijos antes de 2014
quietly sum tuvo_hijo if nunca_f == 1 & grupo_h == 0
local m0 = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grupo_h == 0, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_h0 tuvo_hijo `m0'
guardarV indm_fert_h0_tuvo_hijo

quietly sum tuvo_hijo if nunca_f == 1 & grupo_h == 1
local m0 = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grupo_h == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_h1 tuvo_hijo `m0'
guardarV indm_fert_h1_tuvo_hijo

quietly sum tuvo_hijo if nunca_f == 1 & grupo_h == 2
local m0 = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grupo_h == 2, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_h2 tuvo_hijo `m0'
guardarV indm_fert_h2_tuvo_hijo

* CAMBIO 9 (ERROR 04/11): la media es de nac_acum y cada bloque usa su grupo
quietly sum nac_acum if nunca_f == 1 & grupo_h == 0
local m0 = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15 if grupo_h == 0, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_h0 nac_acum `m0'
guardarV indm_fert_h0_nac_acum

quietly sum nac_acum if nunca_f == 1 & grupo_h == 1
local m0 = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15 if grupo_h == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_h1 nac_acum `m0'
guardarV indm_fert_h1_nac_acum

quietly sum nac_acum if nunca_f == 1 & grupo_h == 2
local m0 = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15 if grupo_h == 2, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_h2 nac_acum `m0'
guardarV indm_fert_h2_nac_acum

postclose pf


use "$est/coefs_indm_fert_corregido.dta", clear
* REVISAR: n_uv cerca de 4.400; nac_acum h0, h1 y h2 con distinto N
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_indm_fert_corregido tuvo_hijo sa_indm
grafico coefs_indm_fert_corregido nac_acum sa_indm
grafico coefs_indm_fert_corregido es_madre sa_indm

log close
