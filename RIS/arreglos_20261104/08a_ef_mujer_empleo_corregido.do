* 08a EFECTO FIJO MUJER, UV FIJA (ITT) M LABORAL
* VERSION CORREGIDA (preparada 06/11/2026). Parte de 08a_ef_mujer_empleo.do (RIS 02/11). Cambios: buscar CAMBIO
* Resumen de cambios:
*   - ERROR 04/11 arreglado: gen double uv_fija (antes se juntaban UV en el cluster)
*   - ingresos en pesos mensuales de 2024 (IPC): ingreso_real e ingreso_trab. Se eliminan ingreso_rel y ln_ingreso
*   - meses trabajados: meses_todas y meses_trab
*   - descriptivas de esta muestra: mujeres por cohorte y año, con hijo menor de 5, y % que ya no vive en su UV fija
* OJO: son 10 regresiones con efecto fijo de mujer (horas). Correr en su propia sesion de Stata


clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
* CAMBIO 1: log nuevo
log using "$est/log_indm_lab_corregido.txt", text replace

* CAMBIO 2: se agregan meses_con_renta, meses_cotizados_total y n_hijos_menor5
pq use rut_inn anio id_uv_2024 g1 muestra_t1 rel_t1 per_edad renta_imponible_anual monto_dep_anual monto_indep_anual meses_con_renta meses_cotizados_total n_hijos_menor5 using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear

*INGRESOS juntando las dos fuentes (igual que antes)
egen monto_cot = rowtotal(monto_dep_anual monto_indep_anual), missing
gen ingreso_anual = renta_imponible_anual
replace ingreso_anual = monto_cot if missing(renta_imponible_anual)
replace ingreso_anual = renta_imponible_anual + monto_indep_anual if !missing(monto_indep_anual) & !missing(renta_imponible_anual)
gen empleo_formal = (ingreso_anual > 0 & !missing(ingreso_anual))
gen ingreso_total = ingreso_anual
replace ingreso_total = 0 if missing(ingreso_total)

* CAMBIO 3: factor IPC (igual que en el 02)
gen factor_ipc = .
replace factor_ipc = 1.5644 if anio == 2014
replace factor_ipc = 1.4985 if anio == 2015
replace factor_ipc = 1.4381 if anio == 2016
replace factor_ipc = 1.4141 if anio == 2017
replace factor_ipc = 1.3796 if anio == 2018
replace factor_ipc = 1.3433 if anio == 2019
replace factor_ipc = 1.3093 if anio == 2020
replace factor_ipc = 1.2613 if anio == 2021
replace factor_ipc = 1.1212 if anio == 2022
replace factor_ipc = 1.0420 if anio == 2023
replace factor_ipc = 1      if anio == 2024
count if missing(factor_ipc)

* CAMBIO 4: ingreso mensual en pesos de 2024 (con ceros y solo las que trabajan)
gen ingreso_real = ingreso_total * factor_ipc / 12
gen ingreso_trab = ingreso_real if empleo_formal == 1

* CAMBIO 5: meses trabajados (igual que en el 02)
egen meses_todas = rowmax(meses_con_renta meses_cotizados_total)
replace meses_todas = 0 if missing(meses_todas)
replace meses_todas = 12 if meses_todas > 12 & !missing(meses_todas)
gen meses_trab = meses_todas if empleo_formal == 1

drop renta_imponible_anual monto_dep_anual monto_indep_anual monto_cot ingreso_anual ingreso_total meses_con_renta meses_cotizados_total factor_ipc


*UV FIJA
gen sin_uv = missing(id_uv_2024, muestra_t1)
sort rut_inn sin_uv anio
* CAMBIO 6 (ERROR 04/11): gen double. En float se pierden digitos del codigo y se juntan UV distintas en el cluster
by rut_inn: gen double uv_fija = id_uv_2024[1]
by rut_inn: gen g1_f = g1[1]
by rut_inn: gen muestra_f = muestra_t1[1]
by rut_inn: gen anio_ent = anio[1]
gen pre_f = (g1_f ==0 | anio_ent < g1_f)
*revisar
tab muestra_f pre_f, m
keep if muestra_f == 1 & pre_f == 1
* REVISAR: debe dar cerca de 4.400, no 1.600
gunique uv_fija

* CAMBIO 7: 1 si ese año la mujer vive en una UV distinta a su UV fija (mide la atenuacion). Va ANTES de reemplazar la UV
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


* CAMBIO 8: DESCRIPTIVAS DE ESTA MUESTRA (UV = UV fija). k = anio - g1_f (g1_f = 0 son las control)
gen uno = 1
gen hijo5 = (n_hijos_menor5 > 0 & !missing(n_hijos_menor5))
bys rut_inn (anio): gen entra = (_n == 1)

*por cohorte, año y balanceada: mujeres, con hijo menor de 5, que entran, % fuera de su UV fija y promedios
preserve 
gcollapse (sum) n_mujeres = uno n_hijo5 = hijo5 n_entran = entra (mean) fuera_uv empleo_formal ingreso_real ingreso_trab meses_todas meses_trab, by(g1_f anio bal)
gen str20 tabla = "cohorte_anio"
tempfile d1
save `d1'
restore 

*madres con hijo menor de 5 POR UV fija, promedio entre UV, por cohorte y año
preserve 
gcollapse (sum) n_madres = uno n_hijo5 = hijo5, by(uv_fija anio g1_f)
gen prop_hijo5 = n_hijo5 / n_madres
gcollapse (count) n_uv = n_madres (mean) madres_por_uv = n_madres hijo5_por_uv = n_hijo5 prop_hijo5, by(g1_f anio)
gen str20 tabla = "uv_hijo5"
append using `d1'
save "$est/desc_indm_lab_corregido.dta", replace 
restore 



* ESTIMACIONES
* CAMBIO 9: archivo nuevo de coeficientes
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_indm_lab_corregido.dta", replace

*empleo formal
quietly sum empleo_formal if nunca_f == 1
local m0 = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm empleo_formal `m0'
guardarV indm_lab_empleo_formal

* CAMBIO 10: ingreso con ceros en pesos de 2024
quietly sum ingreso_real if nunca_f == 1
local m0 = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm ingreso_real `m0'
guardarV indm_lab_ingreso_real

* CAMBIO 11: ingreso de las que trabajan en pesos de 2024 (solo años con ingreso)
quietly sum ingreso_trab if nunca_f == 1
local m0 = r(mean)
eventstudyinteract ingreso_trab d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm ingreso_trab `m0'
guardarV indm_lab_ingreso_trab

* CAMBIO 12: meses, todas
quietly sum meses_todas if nunca_f == 1
local m0 = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm meses_todas `m0'
guardarV indm_lab_meses_todas

* CAMBIO 13: meses, solo las que trabajan
quietly sum meses_trab if nunca_f == 1
local m0 = r(mean)
eventstudyinteract meses_trab d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm meses_trab `m0'
guardarV indm_lab_meses_trab


*PANEL BALANCEADO
quietly sum empleo_formal if nunca_f == 1 & bal == 1
local m0 = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if bal == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_bal empleo_formal `m0'
guardarV indm_lab_bal_empleo_formal

quietly sum ingreso_real if nunca_f == 1 & bal == 1
local m0 = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if bal == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_bal ingreso_real `m0'
guardarV indm_lab_bal_ingreso_real

quietly sum ingreso_trab if nunca_f == 1 & bal == 1
local m0 = r(mean)
eventstudyinteract ingreso_trab d1-d4 d6-d15 if bal == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_bal ingreso_trab `m0'
guardarV indm_lab_bal_ingreso_trab

quietly sum meses_todas if nunca_f == 1 & bal == 1
local m0 = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 if bal == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_bal meses_todas `m0'
guardarV indm_lab_bal_meses_todas

quietly sum meses_trab if nunca_f == 1 & bal == 1
local m0 = r(mean)
eventstudyinteract meses_trab d1-d4 d6-d15 if bal == 1, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_bal meses_trab `m0'
guardarV indm_lab_bal_meses_trab

postclose pf


use "$est/coefs_indm_lab_corregido.dta", clear
* REVISAR: n_uv cerca de 4.400
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_indm_lab_corregido empleo_formal sa_indm
grafico coefs_indm_lab_corregido ingreso_real sa_indm
grafico coefs_indm_lab_corregido ingreso_trab sa_indm
grafico coefs_indm_lab_corregido meses_todas sa_indm
grafico coefs_indm_lab_corregido meses_trab sa_indm

log close
