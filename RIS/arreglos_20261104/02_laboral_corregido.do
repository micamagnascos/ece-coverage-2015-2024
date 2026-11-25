*M LABORAL - MUESTRA V60 MADRES, ENTRADA DESDE EL PRIMER AÑO EN EL RSH
* VERSION CORREGIDA (preparada 06/11/2026). Parte de 02_laboral_entrada.do (RIS 02/11). Cambios: buscar CAMBIO
* Corre PRIMERO: guarda uv_tamano.dta, que usan el 03 y el 01
* Resumen de cambios:
*   - ingresos en pesos mensuales de 2024 (IPC): ingreso_real (con ceros) e ingreso_trab (solo las que trabajan)
*   - se eliminan ingreso_rel, ingreso_mes24, ln_ingreso y todas las estimaciones sin 2015
*   - meses trabajados = maximo entre renta y cotizaciones: meses_todas (con ceros) y meses_trab (solo las que trabajan)
*   - mudanzas: tasa_llegada, tasa_salida, ln_n_mujeres
*   - heterogeneidad por tamaño de UV (grande / chica)

clear all

do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
* CAMBIO 1: log nuevo
log using "$est/log_lab_corregido.txt", text replace

*BASE
* CAMBIO 2: se agrega mueve24 (mudanzas). Se sacan per_fic_horastrabajo y per_fic_trabaja (descartadas)
pq use rut_inn anio id_uv_2024 g1 muestra_t1 rel_t1 per_edad renta_imponible_anual monto_dep_anual monto_indep_anual meses_con_renta meses_cotizados_total n_hijos_menor5 pob_total_uv densidad_ninos_uv mueve24 using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear


* CAMBIO 3: UV del año anterior de cada mujer, para la tasa de salida. Va ANTES de quedarse con muestra_t1
sort rut_inn anio
by rut_inn: gen double uv_ant = id_uv_2024[_n-1] if _n > 1
by rut_inn: gen g1_ant = g1[_n-1] if _n > 1
by rut_inn: gen muestra_ant = muestra_t1[_n-1] if _n > 1

* CAMBIO 4: base de salidas. Cada UV de origen: que proporcion de sus mujeres del año anterior vive en otra UV este año
* mueve24 solo existe desde 2017 (antes la UV esta anclada a 2016)
preserve
keep if muestra_ant == 1 & !missing(mueve24)
gcollapse (mean) tasa_salida = mueve24 (count) n_salida = mueve24 (firstnm) g1 = g1_ant, by(uv_ant anio)
rename uv_ant id_uv_2024
count
save "$muestra/salidas_lab_uv_corregido.dta", replace
restore


keep if muestra_t1 == 1

*años de cada mujer dentro de la muestra
bys rut_inn: gen n_anios_t1 = _N
bys rut_inn: gen tag_m = (_n == 1)
tab n_anios_t1 if tag_m == 1
gen trat = (g1 > 0 & !missing(g1))
gen bal = (n_anios_t1 == 11)
tab trat bal if anio == 2024, row
drop tag_m bal trat

count
tab anio


*INGRESOS juntando las dos fuentes (igual que antes)
egen monto_cot = rowtotal(monto_dep_anual monto_indep_anual), missing
gen ingreso_anual = renta_imponible_anual
replace ingreso_anual = monto_cot if missing(renta_imponible_anual)
*si tiene renta, se le suma el ingreso independiente
replace ingreso_anual = renta_imponible_anual + monto_indep_anual if !missing(monto_indep_anual) & !missing(renta_imponible_anual)
gen empleo_formal = (ingreso_anual > 0 & !missing(ingreso_anual))
gen ingreso_total = ingreso_anual
replace ingreso_total = 0 if missing(ingreso_total)


* CAMBIO 5: factor IPC para llevar cada año a pesos de 2024 (variaciones a 12 meses de junio, INE)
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
* REVISAR: no debe quedar ninguno missing
count if missing(factor_ipc)

* CAMBIO 6: ingreso MENSUAL en pesos de 2024. ingreso_real = todas (con ceros); ingreso_trab = solo las que tienen ingreso
gen ingreso_real = ingreso_total * factor_ipc / 12
gen ingreso_trab = ingreso_real if empleo_formal == 1
* REVISAR: en pesos de 2024 los promedios deberian moverse poco entre años
tabstat ingreso_real ingreso_trab, by(anio) stat(mean p50 n)


* CAMBIO 7: meses trabajados = maximo entre meses con renta y meses cotizados
egen meses_todas = rowmax(meses_con_renta meses_cotizados_total)
replace meses_todas = 0 if missing(meses_todas)
replace meses_todas = 12 if meses_todas > 12 & !missing(meses_todas)
gen meses_trab = meses_todas if empleo_formal == 1
* REVISAR: madres sin ingreso deberian tener 0 meses casi siempre
tab meses_todas empleo_formal

gen uno = 1


*BASE BALANCEADA
* CAMBIO 8: variables nuevas en el collapse
preserve
keep if n_anios_t1 == 11
gunique rut_inn
gcollapse (mean) empleo_formal ingreso_real ingreso_trab meses_todas meses_trab per_edad n_hijos_menor5 (sum) n_mujeres = uno n_con_ingreso = empleo_formal (firstnm) pob_total_uv densidad_ninos_uv g1 rel_t1, by(id_uv_2024 anio)
gunique id_uv_2024
save "$muestra/lab_corregido_bal_uv.dta", replace
restore



*COLAPSO A UV AÑO
* CAMBIO 9: variables nuevas; tasa_llegada = proporcion de las mujeres de la UV que el año anterior vivia en otra UV
gcollapse (mean) empleo_formal ingreso_real ingreso_trab meses_todas meses_trab per_edad n_hijos_menor5 tasa_llegada = mueve24 (sum) n_mujeres = uno n_con_ingreso = empleo_formal (count) n_llegada = mueve24 (firstnm) pob_total_uv densidad_ninos_uv g1 rel_t1, by(id_uv_2024 anio)
count
gunique id_uv_2024
* CAMBIO 10: numero de madres en la UV (mudanzas)
gen ln_n_mujeres = ln(n_mujeres)
save "$muestra/lab_corregido_uv.dta", replace



* CAMBIO 11: TAMAÑO DE LA UV. Poblacion del primer año con dato (2014 en casi todas). Clasificacion fija que usan 02, 03 y 01
preserve
gen sin_pob = missing(pob_total_uv)
sort id_uv_2024 sin_pob anio
by id_uv_2024: gen pob_base = pob_total_uv[1]
by id_uv_2024: keep if _n == 1
gen trat = (g1 > 0 & !missing(g1))
sum pob_base, detail
gen grande = (pob_base > r(p50)) if !missing(pob_base)
* REVISAR Y ANOTAR: cuantas tratadas quedan en cada grupo (mediana y terciles)
tab grande trat, m
xtile terc = pob_base, nq(3)
tab terc trat
tabstat pob_base, by(grande) stat(mean p50 min max n)
keep id_uv_2024 pob_base grande
save "$muestra/uv_tamano.dta", replace
restore

merge m:1 id_uv_2024 using "$muestra/uv_tamano.dta", nogen



*TENDENCIAS POR AÑO Y COHORTE
* CAMBIO 12: se agrega el ingreso en pesos de 2024
preserve
gen emp = empleo_formal * n_mujeres
gen ing = ingreso_real * n_mujeres
gcollapse (sum) emp ing n_mujeres (count) n_uv = n_mujeres, by(anio g1)
save "$est/tend_lab_corregido.dta", replace
restore


gen nunca_tratada = (g1==0)


*BALANCE 2014
* CAMBIO 13: variables nuevas
gen ever_t1 = (g1>0)
global bal_ind empleo_formal ingreso_real ingreso_trab meses_todas meses_trab per_edad n_hijos_menor5 n_mujeres pob_total_uv densidad_ninos_uv
preserve
keep if anio == 2014 & !missing(pob_total_uv)
cap postclose pb
postfile pb str32 var m0 m1 dn m0w m1w dnw using "$est/balance_lab_corregido.dta", replace
foreach v of global bal_ind {
	balance `v'
	}
count if ever_t1 == 0
local n0 = r(N)
count if ever_t1 == 1
post pb ("N_uv") (`n0') (r(N)) (.) (.) (.) (.)
postclose pb
restore


*DUMMIES DE EVENTO
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin
tab rel_t1_bin, gen(d)
count if missing(d1)



* ESTIMACIONES
* CAMBIO 14: archivo nuevo de coeficientes. Se sacan las estimaciones sin 2015, ingreso_rel, ln_ingreso e ingreso_mes24
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_lab_corregido.dta", replace

*Empleo formal
quietly sum empleo_formal if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w empleo_formal `m0w'
guardarV lab_sa_w_empleo_formal

* CAMBIO 15: ingreso con ceros en pesos de 2024
quietly sum ingreso_real if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w ingreso_real `m0w'
guardarV lab_sa_w_ingreso_real

* CAMBIO 16: ingreso de las que trabajan, en pesos de 2024. OJO: pondera por n_con_ingreso
quietly sum ingreso_trab if nunca_tratada == 1 [aw= n_con_ingreso]
local m0w = r(mean)
eventstudyinteract ingreso_trab d1-d4 d6-d15 [aw= n_con_ingreso], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w ingreso_trab `m0w'
guardarV lab_sa_w_ingreso_trab

* CAMBIO 17: meses trabajados, todas las madres (con ceros)
quietly sum meses_todas if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w meses_todas `m0w'
guardarV lab_sa_w_meses_todas

* CAMBIO 18: meses trabajados, solo las que trabajan. OJO: pondera por n_con_ingreso
quietly sum meses_trab if nunca_tratada == 1 [aw= n_con_ingreso]
local m0w = r(mean)
eventstudyinteract meses_trab d1-d4 d6-d15 [aw= n_con_ingreso], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w meses_trab `m0w'
guardarV lab_sa_w_meses_trab

*composicion: hijos menores de 5 por madre
quietly sum n_hijos_menor5 if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract n_hijos_menor5 d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w n_hijos_menor5 `m0w'
guardarV lab_sa_w_n_hijos_menor5


* CAMBIO 19: MUDANZAS (robustez). Sin covariables
*tasa de llegada (UV de destino), pondera por mujeres con dato de mudanza
quietly sum tasa_llegada if nunca_tratada == 1 [aw= n_llegada]
local m0w = r(mean)
eventstudyinteract tasa_llegada d1-d4 d6-d15 [aw= n_llegada], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov tasa_llegada `m0w'
guardarV lab_sa_mov_tasa_llegada

*numero de madres en la UV (log), sin ponderar: es un conteo de la UV
quietly sum ln_n_mujeres if nunca_tratada == 1
local m0 = r(mean)
eventstudyinteract ln_n_mujeres d1-d4 d6-d15, cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov ln_n_mujeres `m0'
guardarV lab_sa_mov_ln_n_mujeres


* CAMBIO 20: HETEROGENEIDAD POR TAMAÑO DE UV (grande = sobre la mediana de poblacion)
quietly sum empleo_formal if nunca_tratada == 1 & grande == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grande == 1 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_grande empleo_formal `m0w'
guardarV lab_sa_w_grande_empleo_formal

quietly sum empleo_formal if nunca_tratada == 1 & grande == 0 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grande == 0 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_chica empleo_formal `m0w'
guardarV lab_sa_w_chica_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 & grande == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grande == 1 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_grande ingreso_real `m0w'
guardarV lab_sa_w_grande_ingreso_real

quietly sum ingreso_real if nunca_tratada == 1 & grande == 0 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grande == 0 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_chica ingreso_real `m0w'
guardarV lab_sa_w_chica_ingreso_real



* CAMBIO 21: TASA DE SALIDA (base aparte, por UV de origen)
preserve
use "$muestra/salidas_lab_uv_corregido.dta", clear
merge m:1 id_uv_2024 using "$muestra/uv_tamano.dta", keep(master match) nogen
gen nunca_tratada = (g1 == 0)
gen rel_t1 = anio - g1 if g1 > 0
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: deben aparecer los 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)

quietly sum tasa_salida if nunca_tratada == 1 [aw= n_salida]
local m0w = r(mean)
eventstudyinteract tasa_salida d1-d4 d6-d15 [aw= n_salida], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov tasa_salida `m0w'
guardarV lab_sa_mov_tasa_salida
restore



*PANEL BALANCEADO
* CAMBIO 22: mismas variables nuevas, sin covariables (igual que antes)
preserve
use "$muestra/lab_corregido_bal_uv.dta", clear
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin, gen(d)

quietly sum empleo_formal if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal empleo_formal `m0w'
guardarV lab_sa_w_bal_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal ingreso_real `m0w'
guardarV lab_sa_w_bal_ingreso_real

quietly sum ingreso_trab if nunca_tratada == 1 [aw= n_con_ingreso]
local m0w = r(mean)
eventstudyinteract ingreso_trab d1-d4 d6-d15 [aw= n_con_ingreso], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal ingreso_trab `m0w'
guardarV lab_sa_w_bal_ingreso_trab

quietly sum meses_todas if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal meses_todas `m0w'
guardarV lab_sa_w_bal_meses_todas

quietly sum meses_trab if nunca_tratada == 1 [aw= n_con_ingreso]
local m0w = r(mean)
eventstudyinteract meses_trab d1-d4 d6-d15 [aw= n_con_ingreso], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal meses_trab `m0w'
guardarV lab_sa_w_bal_meses_trab

restore

postclose pf



use "$est/coefs_lab_corregido.dta", clear

grafico coefs_lab_corregido empleo_formal sa_w
grafico coefs_lab_corregido ingreso_real sa_w
grafico coefs_lab_corregido ingreso_trab sa_w
grafico coefs_lab_corregido meses_todas sa_w
grafico coefs_lab_corregido meses_trab sa_w
grafico coefs_lab_corregido n_hijos_menor5 sa_w

grafico coefs_lab_corregido tasa_llegada sa_mov
grafico coefs_lab_corregido tasa_salida sa_mov
grafico coefs_lab_corregido ln_n_mujeres sa_mov

grafico coefs_lab_corregido empleo_formal sa_w_grande
grafico coefs_lab_corregido empleo_formal sa_w_chica
grafico coefs_lab_corregido ingreso_real sa_w_grande
grafico coefs_lab_corregido ingreso_real sa_w_chica

grafico coefs_lab_corregido empleo_formal sa_w_bal
grafico coefs_lab_corregido ingreso_real sa_w_bal
grafico coefs_lab_corregido ingreso_trab sa_w_bal
grafico coefs_lab_corregido meses_todas sa_w_bal
grafico coefs_lab_corregido meses_trab sa_w_bal


log close
