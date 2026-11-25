*32 ROBUSTEZ A NIVEL UV (rapido: usa bases UV-año que ya guardaron el 02, el 03 y el 01 corregidos)
* NUEVO (preparado 21/11/2026)
* A. Mudanzas (llegadas y salidas) SIN las cohortes 2015, 2016 y 2017
*    Por que: las tasas existen desde 2017, esas cohortes no tienen k = -1 y quedaban mal normalizadas
* B. Solo UV que en algun momento reciben jardin (ever-treated), Callaway-Sant'Anna con control "todavia no tratadas"
*    Cada año el control son las UV que aun no abren: se achica con el tiempo. Ventana k = -5 a 6
* OJO: en A hay 11 dummies (d1-d4 d6-d12), no 14. Revisar el tab de rel_t1_bin antes de cada estimacion

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_robustez_extra.txt", text replace

capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_robustez_extra.dta", replace


*A1. LLEGADAS, MUESTRA LABORAL (sin cohortes 2015-2017)
use "$muestra/lab_corregido_uv.dta", clear
drop if inlist(g1, 2015, 2016, 2017)
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 12 valores de -5 a 6
tab rel_t1_bin
tab rel_t1_bin, gen(d)
quietly sum tasa_llegada if nunca_tratada == 1 [aw= n_llegada]
local m0w = r(mean)
eventstudyinteract tasa_llegada d1-d4 d6-d12 [aw= n_llegada], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov18 tasa_llegada_lab `m0w'
guardarV mov18_lab_tasa_llegada

*A2. SALIDAS, MUESTRA LABORAL (sin cohortes 2015-2017)
use "$muestra/salidas_lab_uv_corregido.dta", clear
drop if inlist(g1, 2015, 2016, 2017)
gen nunca_tratada = (g1 == 0)
gen rel_t1 = anio - g1 if g1 > 0
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin
tab rel_t1_bin, gen(d)
quietly sum tasa_salida if nunca_tratada == 1 [aw= n_salida]
local m0w = r(mean)
eventstudyinteract tasa_salida d1-d4 d6-d12 [aw= n_salida], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov18 tasa_salida_lab `m0w'
guardarV mov18_lab_tasa_salida

*A3. LLEGADAS, MUESTRA FERTILIDAD (sin cohortes 2015-2017)
use "$muestra/fert_corregido_uv.dta", clear
drop if inlist(g1, 2015, 2016, 2017)
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin
tab rel_t1_bin, gen(d)
quietly sum tasa_llegada if nunca_tratada == 1 [aw= n_llegada]
local m0w = r(mean)
eventstudyinteract tasa_llegada d1-d4 d6-d12 [aw= n_llegada], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov18 tasa_llegada_fert `m0w'
guardarV mov18_fert_tasa_llegada

*A4. SALIDAS, MUESTRA FERTILIDAD (sin cohortes 2015-2017)
use "$muestra/salidas_fert_uv_corregido.dta", clear
drop if inlist(g1, 2015, 2016, 2017)
gen nunca_tratada = (g1 == 0)
gen rel_t1 = anio - g1 if g1 > 0
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin
tab rel_t1_bin, gen(d)
quietly sum tasa_salida if nunca_tratada == 1 [aw= n_salida]
local m0w = r(mean)
eventstudyinteract tasa_salida d1-d4 d6-d12 [aw= n_salida], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov18 tasa_salida_fert `m0w'
guardarV mov18_fert_tasa_salida


postclose pf

use "$est/coefs_robustez_extra.dta", clear
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_robustez_extra tasa_llegada_lab sa_mov18
grafico coefs_robustez_extra tasa_salida_lab sa_mov18


* CAMBIO 1: B rehecha. Antes: control fijo = cohortes 2022-2024 con Sun-Abraham. Ahora: Callaway-Sant'Anna con control "todavia no tratadas"
*B. SOLO UV EVER-TREATED (g1 > 0). CONTROL = UV QUE TODAVIA NO RECIBEN JARDIN (notyet): el control se achica cada año
* Igual que el 23 (03/11): peso fijo por UV, long2 (los pre se miden contra k = -1, como en SA). Ventana -5 a 6
* En 2024 ya no queda control: los k altos solo salen de cohortes antiguas y muy pocas UV de control
* CAMBIO 3: semilla fija (set seed) antes de cada estat (los errores estandar de csdid son por bootstrap: asi el grafico y lo guardado son iguales y reproducibles)

*programa para guardar coeficientes (b, se por k) y matriz V de csdid despues de "estat event, post"
capture program drop guardarcs
program define guardarcs
	args nombre y nuv
	ereturn display
	matrix T = r(table)'
	matrix V = e(V)
	local rn : rownames T
	preserve
	clear
	svmat T, names(col)
	gen str20 termino = ""
	local i = 1
	foreach r of local rn {
		replace termino = "`r'" in `i'
		local ++i
	}
	gen str20 modelo = "cs_notyet"
	gen str20 outcome = "`y'"
	gen n_uv = `nuv'
	keep modelo outcome termino b se n_uv
	save "$est/cs_`nombre'.dta", replace
	clear
	svmat V, names(col)
	save "$est/V_cs_`nombre'.dta", replace
	restore
end


*B1. MATRICULA
use "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_uv_v60.dta", clear
keep if muestra_t1 == 1 & g1 > 0 & !missing(g1)
* REVISAR Y ANOTAR: UV por cohorte (deben ser solo tratadas, ~319)
tab g1 if anio == 2014
gunique id_uv_2024
local nuv = r(J)
bys id_uv_2024: egen w_uv = mean(n_ninos)
csdid tasa_matricula [iw= w_uv], ivar(id_uv_2024) time(anio) gvar(g1) notyet long2
* ANOTAR: efecto promedio
set seed 20261122
estat simple
set seed 20261122
estat event, window(-5 6)
csdid_plot
graph export "$est/cs_notyet_tasa_matricula.png", replace
set seed 20261122
estat event, window(-5 6) post
guardarcs notyet_tasa_matricula tasa_matricula `nuv'

*B2. EMPLEO (base UV-año del 02 corregido)
use "$muestra/lab_corregido_uv.dta", clear
keep if g1 > 0 & !missing(g1)
tab g1 if anio == 2014
gunique id_uv_2024
local nuv = r(J)
bys id_uv_2024: egen w_uv = mean(n_mujeres)
csdid empleo_formal [iw= w_uv], ivar(id_uv_2024) time(anio) gvar(g1) notyet long2
set seed 20261122
estat simple
set seed 20261122
estat event, window(-5 6)
csdid_plot
graph export "$est/cs_notyet_empleo_formal.png", replace
set seed 20261122
estat event, window(-5 6) post
guardarcs notyet_empleo_formal empleo_formal `nuv'

*B3. INGRESO CON CEROS (misma base)
use "$muestra/lab_corregido_uv.dta", clear
keep if g1 > 0 & !missing(g1)
gunique id_uv_2024
local nuv = r(J)
bys id_uv_2024: egen w_uv = mean(n_mujeres)
csdid ingreso_real [iw= w_uv], ivar(id_uv_2024) time(anio) gvar(g1) notyet long2
set seed 20261122
estat simple
set seed 20261122
estat event, window(-5 6)
csdid_plot
graph export "$est/cs_notyet_ingreso_real.png", replace
set seed 20261122
estat event, window(-5 6) post
guardarcs notyet_ingreso_real ingreso_real `nuv'

* CAMBIO 2: se agrega fertilidad
*B4. TUVO HIJO (base UV-año del 01 corregido)
use "$muestra/fert_corregido_uv.dta", clear
keep if g1 > 0 & !missing(g1)
tab g1 if anio == 2014
gunique id_uv_2024
local nuv = r(J)
bys id_uv_2024: egen w_uv = mean(n_mujeres)
csdid tuvo_hijo [iw= w_uv], ivar(id_uv_2024) time(anio) gvar(g1) notyet long2
set seed 20261122
estat simple
set seed 20261122
estat event, window(-5 6)
csdid_plot
graph export "$est/cs_notyet_tuvo_hijo.png", replace
set seed 20261122
estat event, window(-5 6) post
guardarcs notyet_tuvo_hijo tuvo_hijo `nuv'

*JUNTAR LOS 4 DE CSDID
use "$est/cs_notyet_tasa_matricula.dta", clear
append using "$est/cs_notyet_empleo_formal.dta"
append using "$est/cs_notyet_ingreso_real.dta"
append using "$est/cs_notyet_tuvo_hijo.dta"
* REVISAR: 4 outcomes, cada uno con Pre_avg, Post_avg, Tm5 a Tm1 y Tp0 a Tp6
tab termino outcome
save "$est/coefs_cs_notyet_extra.dta", replace

log close
