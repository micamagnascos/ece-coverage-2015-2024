*29 LABORAL - MADRES SEGUN SI TRABAJABAN EN 2014
* NUEVO (preparado 21/11/2026, rehecho 22/11)
* Pregunta: ¿cambia el ingreso de las madres que ya trabajaban ANTES de la apertura?
* Por que es valido: "trabajaba en 2014" es anterior a toda apertura (cohortes 2015+), el jardin no lo pudo afectar
*   - resultado = ingreso CON CEROS (si deja de trabajar cuenta 0). NO se condiciona en trabajar en cada año
*   - solo madres que estan en la muestra en 2014
*   - grupos: trabajaba en 2014 / trabajaba los 12 meses de 2014 / no trabajaba en 2014
* PRINCIPAL: EF de UV, igual que el 02 (rapido)
* ROBUSTEZ: EF de mujer con UV fija, igual que el 08a, solo ingreso de las que trabajaban (1 regresion, lenta)


clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_trab14_meses.txt", text replace

pq use rut_inn anio id_uv_2024 g1 muestra_t1 rel_t1 per_edad renta_imponible_anual monto_dep_anual monto_indep_anual meses_con_renta meses_cotizados_total using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear

*INGRESOS (igual que el 02 y el 08a corregidos)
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
count if missing(factor_ipc)
gen ingreso_real = ingreso_total * factor_ipc / 12

egen meses_todas = rowmax(meses_con_renta meses_cotizados_total)
replace meses_todas = 0 if missing(meses_todas)
replace meses_todas = 12 if meses_todas > 12 & !missing(meses_todas)

drop renta_imponible_anual monto_dep_anual monto_indep_anual monto_cot ingreso_anual ingreso_total meses_con_renta meses_cotizados_total factor_ipc


*GRUPOS SEGUN 2014 (fijos para cada mujer). Solo madres que estan en la muestra en 2014
gen e14 = empleo_formal if anio == 2014 & muestra_t1 == 1
gen m14 = meses_todas if anio == 2014 & muestra_t1 == 1
bys rut_inn: egen trab14 = max(e14)
bys rut_inn: egen meses14 = max(m14)
gen trab14_12 = (meses14 == 12) if !missing(meses14)
drop e14 m14
keep if !missing(trab14)
gunique rut_inn
* REVISAR Y ANOTAR: mujeres en cada grupo, tratadas (g1 > 0) y control
bys rut_inn: gen tag_m = (_n == 1)
tab trab14 if tag_m == 1
tab trab14_12 trab14 if tag_m == 1
gen trat = (g1 > 0)
tab trab14 trat if tag_m == 1, col
drop tag_m trat


capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_trab14_meses.dta", replace


*************************************************************
*1. PRINCIPAL: EF DE UV (igual que el 02: UV-año, ponderado, controla edad promedio)
*************************************************************
* base de mujeres-año guardada aparte (se vuelve a usar en cada paso)
gen uno = 1
tempfile base
save `base'

*DESCRIPTIVAS: por grupo de 2014, cohorte y año (nivel previo para leer los efectos en %)
use `base', clear
keep if muestra_t1 == 1
gcollapse (sum) n_mujeres = uno (mean) empleo_formal ingreso_real meses_todas, by(trab14 trab14_12 g1 anio)
save "$est/desc_trab14_meses.dta", replace

*COLAPSO A UV-AÑO, un grupo a la vez
use `base', clear
keep if muestra_t1 == 1 & trab14 == 1
gcollapse (mean) empleo_formal ingreso_real meses_todas per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
gen grupo = "tr14"
tempfile g1t
save `g1t'

use `base', clear
keep if muestra_t1 == 1 & trab14_12 == 1
gcollapse (mean) empleo_formal ingreso_real meses_todas per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
gen grupo = "tr14m12"
tempfile g2t
save `g2t'

use `base', clear
keep if muestra_t1 == 1 & trab14 == 0
gcollapse (mean) empleo_formal ingreso_real meses_todas per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
gen grupo = "notr14"
append using `g1t'
append using `g2t'
tab grupo anio

*DUMMIES DE EVENTO
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)

*A. TRABAJABAN EN 2014: ingreso con ceros y empleo (¿siguen trabajando?)
quietly sum ingreso_real if nunca_tratada == 1 & grupo == "tr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "tr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_tr14 ingreso_real `m0w'
guardarV tr14_ingreso_real

quietly sum empleo_formal if nunca_tratada == 1 & grupo == "tr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grupo == "tr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_tr14 empleo_formal `m0w'
guardarV tr14_empleo_formal

*B. TRABAJABAN LOS 12 MESES DE 2014: ingreso con ceros
quietly sum ingreso_real if nunca_tratada == 1 & grupo == "tr14m12" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "tr14m12" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_tr14m12 ingreso_real `m0w'
guardarV tr14m12_ingreso_real

*C. NO TRABAJABAN EN 2014: empleo (¿entran a trabajar?)
quietly sum empleo_formal if nunca_tratada == 1 & grupo == "notr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grupo == "notr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_notr14 empleo_formal `m0w'
guardarV notr14_empleo_formal


*INGRESO CON CEROS DE LAS QUE NO TRABAJABAN ENN 2014 
quietly sum ingreso_real if nunca_tratada == 1 & grupo == "notr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "notr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_notr14 ingreso_real `m0w'
guardarV notr14_ingreso_real

*MESES CON CEROS, TRAAJABAN EN 2014
quietly sum meses_todas if nunca_tratada == 1 & grupo == "tr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 if grupo == "tr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_tr14 meses_todas `m0w'
guardarV tr14_meses_todas

*MESES CON CEROS, no trabajan en 2014 
quietly sum meses_todas if nunca_tratada == 1 & grupo == "notr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 if grupo == "notr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_notr14 meses_todas `m0w'
guardarV notr14_meses_todas


/*************************************************************
*2. ROBUSTEZ: EF DE MUJER, UV FIJA (igual que el 08a corregido). Solo ingreso de las que trabajaban en 2014
*************************************************************
use `base', clear
gen sin_uv = missing(id_uv_2024, muestra_t1)
sort rut_inn sin_uv anio
by rut_inn: gen double uv_fija = id_uv_2024[1]
by rut_inn: gen g1_f = g1[1]
by rut_inn: gen muestra_f = muestra_t1[1]
by rut_inn: gen anio_ent = anio[1]
gen pre_f = (g1_f == 0 | anio_ent < g1_f)
keep if muestra_f == 1 & pre_f == 1
* REVISAR: todas deben tener anio_ent == 2014
tab anio_ent
replace id_uv_2024 = uv_fija
keep if trab14 == 1
gunique rut_inn
gunique uv_fija

gen nunca_f = (g1_f == 0)
gen rel_f = anio - g1_f if g1_f > 0
gen rel_t1_bin = rel_f
replace rel_t1_bin = -5 if rel_f < -5
replace rel_t1_bin = -1 if missing(rel_f)
tab rel_t1_bin
tab rel_t1_bin, gen(d)
count if missing(d1)

quietly sum ingreso_real if nunca_f == 1
local m0 = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_tr14 ingreso_real `m0'
guardarV indm_tr14_ingreso_real
*/
postclose pf


use "$est/coefs_trab14_meses.dta", clear
* REVISAR: N y n_uv de cada modelo (n_uv cerca de 4.400)
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_trab14_meses ingreso_real sa_w_notr14
grafico coefs_trab14_meses meses_todas sa_w_tr14
grafico coefs_trab14_meses meses_todas sa_w_notr14

log close
