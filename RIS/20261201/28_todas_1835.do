*28 LABORAL - TODAS LAS MUJERES V60 DE 18 A 49 (tengan o no hijos). Estimacion "tipo Carneiro"
* NUEVO (preparado 21/11/2026). Reemplaza al 21 (27/10): mismas variables que el 02 corregido
*   - empleo formal, ingreso con ceros en pesos mensuales de 2024 (IPC), meses trabajados (con ceros)
*   - placebo: mujeres que NUNCA tienen un hijo menor de 5 en 2014-2024 (no pueden usar el jardin)
* LENTO (merges con rentas y cotizaciones): dejar corriendo

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_todas_1835.txt", text replace


*1. MUESTRA: mujeres v60 de 18 a 49 cada año (es la base de fertilidad del 09, sin el corte de edad en 2014)
* CAMBIO 1: se agregan tuvo_hijo (fertilidad) y mueve24 (mudanzas)
pq use rut_inn anio id_uv_2024 g1 muestra_t1 rel_t1 per_edad n_hijos_menor5 tuvo_hijo mueve24 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\bases_muestra/muestra_fertilidad_v60.parquet", clear
duplicates drop rut_inn anio, force


*MUESTRA DE FERTILIDAD 18 A 35 EN 2014
bys rut_inn (anio): gen edad14 = per_edad[1] - (anio[1]- 2014)
keep if inrange(edad14, 18, 35)
gunique rut_inn

* CAMBIO 2: TASA DE SALIDA (igual que el 01): UV del año anterior. Va ANTES de quedarse con muestra_t1
sort rut_inn anio
by rut_inn: gen double uv_ant = id_uv_2024[_n-1] if _n > 1
by rut_inn: gen g1_ant = g1[_n-1] if _n > 1
by rut_inn: gen muestra_ant = muestra_t1[_n-1] if _n > 1
preserve
keep if muestra_ant == 1 & !missing(mueve24)
gcollapse (mean) tasa_salida = mueve24 (count) n_salida = mueve24 (firstnm) g1 = g1_ant, by(uv_ant anio)
rename uv_ant id_uv_2024
count
save "$muestra/salidas_todas_1835_uv.dta", replace
restore
drop uv_ant g1_ant muestra_ant

keep if muestra_t1 == 1
count
gunique rut_inn

* CAMBIO 3: años de cada mujer en la muestra (balanceada = los 11 años, son las de 18 a 39 en 2014)
bys rut_inn: gen n_anios_t1 = _N
bys rut_inn: gen tag_m = (_n == 1)
tab n_anios_t1 if tag_m == 1
drop tag_m

* placebo: 1 si la mujer tiene algun año con hijo menor de 5 (0 = nunca, no puede usar el jardin)
gen hijo5 = (n_hijos_menor5 > 0 & !missing(n_hijos_menor5))
bys rut_inn: egen alguna_h5 = max(hijo5)
* REVISAR Y ANOTAR: % de mujeres (y mujer-años) que nunca tienen hijo menor de 5
bys rut_inn: gen tag_m = (_n == 1)
tab alguna_h5 if tag_m == 1
tab alguna_h5
drop tag_m hijo5


*2. RENTAS Y COTIZACIONES (igual que el 09)
rename anio year
merge 1:1 year rut_inn using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\rentas/rentas_rut_panelfinal.dta", keepusing(renta_imponible_anual meses_con_renta) keep(master match) nogen
rename year anio

merge 1:1 anio rut_inn using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\cotizaciones/panel_cotizaciones_run_anio.dta", keepusing(monto_dep_anual monto_indep_anual meses_cotizados_total) keep(master match) nogen


*3. OUTCOMES (igual que el 02 corregido)
egen monto_cot = rowtotal(monto_dep_anual monto_indep_anual), missing
gen ingreso_anual = renta_imponible_anual
replace ingreso_anual = monto_cot if missing(renta_imponible_anual)
replace ingreso_anual = renta_imponible_anual + monto_indep_anual if !missing(monto_indep_anual) & !missing(renta_imponible_anual)
gen empleo_formal = (ingreso_anual > 0 & !missing(ingreso_anual))
gen ingreso_total = ingreso_anual
replace ingreso_total = 0 if missing(ingreso_total)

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
gen ingreso_real = ingreso_total * factor_ipc / 12

egen meses_todas = rowmax(meses_con_renta meses_cotizados_total)
replace meses_todas = 0 if missing(meses_todas)
replace meses_todas = 12 if meses_todas > 12 & !missing(meses_todas)

* REVISAR: empleo e ingreso por año, todas vs nunca con hijo menor de 5
tabstat empleo_formal ingreso_real meses_todas, by(anio) stat(mean n)
tabstat empleo_formal ingreso_real meses_todas, by(alguna_h5) stat(mean n)

gen uno = 1


* CAMBIO 4: BASE BALANCEADA (solo todas), igual que el 02
preserve
keep if n_anios_t1 == 11
gunique rut_inn
gcollapse (mean) empleo_formal ingreso_real meses_todas tuvo_hijo per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
gunique id_uv_2024
save "$muestra/todas_bal_1835_uv.dta", replace
restore


*BASE BALANCEADA DEL PLACEBO
preserve
keep if n_anios_t1 == 11 & alguna_h5 == 0
gunique rut_inn 
gcollapse (mean) empleo_formal ingreso_real meses_todas tuvo_hijo per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
gunique id_uv_2024
save "$muestra/sinh5_bal_1835_uv.dta", replace
restore


*4. COLAPSO A UV-AÑO: todas, y placebo (nunca con hijo menor de 5)
* CAMBIO 5: se agregan tuvo_hijo, n_hijos_menor5 y la tasa de llegada (igual que el 02)
preserve
keep if alguna_h5 == 0
gcollapse (mean) empleo_formal ingreso_real meses_todas tuvo_hijo n_hijos_menor5 per_edad tasa_llegada = mueve24 (sum) n_mujeres = uno (count) n_llegada = mueve24 (firstnm) g1 rel_t1, by(id_uv_2024 anio)
gen grupo = "sinh5"
tempfile sinh5
save `sinh5'
restore

gcollapse (mean) empleo_formal ingreso_real meses_todas tuvo_hijo n_hijos_menor5 per_edad tasa_llegada = mueve24 (sum) n_mujeres = uno (count) n_llegada = mueve24 (firstnm) g1 rel_t1, by(id_uv_2024 anio)
gen grupo = "todas"
append using `sinh5'
* CAMBIO 6: numero de mujeres en la UV (mudanzas)
gen ln_n_mujeres = ln(n_mujeres)
count
tab grupo anio
save "$muestra/todas_1835_uv.dta", replace


*5. TENDENCIAS POR AÑO Y COHORTE (para el nivel previo de las tratadas)
* CAMBIO 7: se agregan los nacimientos
preserve
gen emp = empleo_formal * n_mujeres
gen ing = ingreso_real * n_mujeres
gen mes = meses_todas * n_mujeres
gen nac = tuvo_hijo * n_mujeres
gcollapse (sum) emp ing mes nac n_mujeres (count) n_uv = n_mujeres, by(grupo anio g1)
save "$est/tend_todas_1835.dta", replace
restore


*DUMMIES DE EVENTO
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9, la fila 5 es -1
tab rel_t1_bin
tab rel_t1_bin, gen(d)
count if missing(d1)


* ESTIMACIONES (mismo modelo que el 02: ponderado, controla edad promedio)
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_todas_1835.dta", replace

*A. TODAS LAS MUJERES
quietly sum empleo_formal if nunca_tratada == 1 & grupo == "todas" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grupo == "todas" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_todas empleo_formal `m0w'
guardarV todas_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 & grupo == "todas" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "todas" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_todas ingreso_real `m0w'
guardarV todas_ingreso_real

quietly sum meses_todas if nunca_tratada == 1 & grupo == "todas" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 if grupo == "todas" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_todas meses_todas `m0w'
guardarV todas_meses_todas

* CAMBIO 8: fertilidad (igual que el 01)
quietly sum tuvo_hijo if nunca_tratada == 1 & grupo == "todas" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grupo == "todas" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_todas tuvo_hijo `m0w'
guardarV todas_tuvo_hijo

* CAMBIO 9: composicion, hijos menores de 5 por mujer (igual que el 02)
quietly sum n_hijos_menor5 if nunca_tratada == 1 & grupo == "todas" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract n_hijos_menor5 d1-d4 d6-d15 if grupo == "todas" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_todas n_hijos_menor5 `m0w'
guardarV todas_n_hijos_menor5

* CAMBIO 10: numero de mujeres en la UV (log), sin ponderar ni covariables (igual que el 02)
quietly sum ln_n_mujeres if nunca_tratada == 1 & grupo == "todas"
local m0 = r(mean)
eventstudyinteract ln_n_mujeres d1-d4 d6-d15 if grupo == "todas", cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov_todas ln_n_mujeres `m0'
guardarV todas_ln_n_mujeres

*B. PLACEBO: MUJERES QUE NUNCA TIENEN HIJO MENOR DE 5 (el efecto deberia ser cero)
quietly sum empleo_formal if nunca_tratada == 1 & grupo == "sinh5" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grupo == "sinh5" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_sinh5 empleo_formal `m0w'
guardarV sinh5_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 & grupo == "sinh5" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "sinh5" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_sinh5 ingreso_real `m0w'
guardarV sinh5_ingreso_real


* CAMBIO 11: LLEGADAS, sin cohortes 2015-2017 (igual que el 32: mueve24 existe desde 2017). Solo 11 dummies
preserve
keep if grupo == "todas"
drop if inlist(g1, 2015, 2016, 2017)
drop d1-d15
* REVISAR: 12 valores de -5 a 6
tab rel_t1_bin
tab rel_t1_bin, gen(d)
quietly sum tasa_llegada if nunca_tratada == 1 [aw= n_llegada]
local m0w = r(mean)
eventstudyinteract tasa_llegada d1-d4 d6-d12 [aw= n_llegada], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov18_todas tasa_llegada `m0w'
guardarV mov18_todas_tasa_llegada
restore


* CAMBIO 12: SALIDAS (UV de origen), sin cohortes 2015-2017. Solo 11 dummies
preserve
use "$muestra/salidas_todas_1835_uv.dta", clear
drop if inlist(g1, 2015, 2016, 2017)
gen nunca_tratada = (g1 == 0)
gen rel_t1 = anio - g1 if g1 > 0
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 12 valores de -5 a 6
tab rel_t1_bin
tab rel_t1_bin, gen(d)
quietly sum tasa_salida if nunca_tratada == 1 [aw= n_salida]
local m0w = r(mean)
eventstudyinteract tasa_salida d1-d4 d6-d12 [aw= n_salida], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov18_todas tasa_salida `m0w'
guardarV mov18_todas_tasa_salida
restore


* CAMBIO 13: PANEL BALANCEADO, sin covariables (igual que el 02 y el 01)
preserve
use "$muestra/todas_bal_1835_uv.dta", clear
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)

quietly sum empleo_formal if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal_todas empleo_formal `m0w'
guardarV bal_todas_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal_todas ingreso_real `m0w'
guardarV bal_todas_ingreso_real

quietly sum meses_todas if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal_todas meses_todas `m0w'
guardarV bal_todas_meses_todas

quietly sum tuvo_hijo if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal_todas tuvo_hijo `m0w'
guardarV bal_todas_tuvo_hijo
restore

*PLACEBO BALANCEADO
preserve 
use "$muestra/sinh5_bal_1835_uv.dta", clear 
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)

quietly sum empleo_formal if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal_sinh5 empleo_formal `m0w'
guardarV bal_sinh5_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal_sinh5 ingreso_real `m0w'
guardarV bal_sinh5_ingreso_real
restore


postclose pf


use "$est/coefs_todas_1835.dta", clear
* REVISAR: N y n_uv de cada modelo (n_uv cerca de 4.450)
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_todas_1835 empleo_formal sa_w_todas
grafico coefs_todas_1835 ingreso_real sa_w_todas
grafico coefs_todas_1835 empleo_formal sa_w_sinh5
grafico coefs_todas_1835 empleo_formal sa_w_bal_sinh5
grafico coefs_todas_1835 ingreso_real sa_w_sinh5
grafico coefs_todas_1835 ingreso_real sa_w_bal_sinh5


* CAMBIO 14: grafico de fertilidad
grafico coefs_todas_1835 tuvo_hijo sa_w_todas

log close
