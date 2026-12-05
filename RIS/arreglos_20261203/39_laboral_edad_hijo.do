*39 LABORAL - MADRES SEGUN LA EDAD DE SU HIJO MENOR
* NUEVO (preparado 03/12/2026). Misma muestra y modelo que el 02 corregido
* Pregunta: ¿el efecto en empleo e ingreso viene de las madres con hijo en edad de sala cuna o de jardin?
* Grupos (cada año, segun la edad del hijo MENOR ese año):
*   sc = hijo menor de 3 (sala cuna)
*   jd = hijo menor tiene 3 o 4 (jardin)
*   sin = no tiene hijo menor de 5 ese año
* OJO: el grupo cambia año a año (la madre pasa de sc a jd a sin)

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_edad_hijo.txt", text replace


*1. AÑO DE NACIMIENTO DEL HIJO MENOR, POR MADRE Y AÑO
use rut_inn anio_nac_hijo using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\hijos\hijos_filtrado_2014_2024.dta", clear
keep if inrange(anio_nac_hijo, 2010, 2024)
*cada hijo aparece en los 5 años en que es menor de 5
expand 5
bys rut_inn anio_nac_hijo: gen anio = anio_nac_hijo + mod(_n - 1, 5)
keep if inrange(anio, 2014, 2024)
gcollapse (max) nac_menor = anio_nac_hijo, by(rut_inn anio)
gen edad_menor = anio - nac_menor
* REVISAR: edad_menor solo de 0 a 4
tab edad_menor
tempfile menor
save `menor'


*2. BASE LABORAL (igual que el 02)
pq use rut_inn anio id_uv_2024 g1 muestra_t1 rel_t1 per_edad renta_imponible_anual monto_dep_anual monto_indep_anual n_hijos_menor5 using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear
keep if muestra_t1 == 1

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


*3. PEGAR EDAD DEL HIJO MENOR Y ARMAR GRUPOS
merge 1:1 rut_inn anio using `menor', keep(master match)
gen grupo = "sin"
replace grupo = "sc" if _merge == 3 & edad_menor <= 2
replace grupo = "jd" if _merge == 3 & edad_menor >= 3
drop _merge
* REVISAR Y ANOTAR: "sin" debe calzar con n_hijos_menor5 == 0 (diferencias chicas por hijos fallecidos)
tab grupo anio
tab grupo if n_hijos_menor5 == 0
gen uno = 1


*4. COLAPSO A UV-AÑO-GRUPO
gcollapse (mean) empleo_formal ingreso_real per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio grupo)
* REVISAR: madres por grupo y año
table anio grupo, statistic(sum n_mujeres)

gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)


*5. ESTIMACIONES (igual que el 02: SA, ponderado por madres, controla edad promedio)
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_edad_hijo.dta", replace

*A. HIJO MENOR DE 3 (SALA CUNA)
quietly sum empleo_formal if nunca_tratada == 1 & grupo == "sc" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grupo == "sc" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_sc empleo_formal `m0w'
guardarV sc_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 & grupo == "sc" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "sc" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_sc ingreso_real `m0w'
guardarV sc_ingreso_real

*B. HIJO MENOR DE 3 O 4 AÑOS (JARDIN)
quietly sum empleo_formal if nunca_tratada == 1 & grupo == "jd" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grupo == "jd" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_jd empleo_formal `m0w'
guardarV jd_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 & grupo == "jd" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "jd" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_jd ingreso_real `m0w'
guardarV jd_ingreso_real

*C. SIN HIJO MENOR DE 5 ESE AÑO
quietly sum empleo_formal if nunca_tratada == 1 & grupo == "sin" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grupo == "sin" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_sin empleo_formal `m0w'
guardarV sin_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 & grupo == "sin" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "sin" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_sin ingreso_real `m0w'
guardarV sin_ingreso_real

postclose pf


use "$est/coefs_edad_hijo.dta", clear
* REVISAR: N y n_uv de cada modelo
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_edad_hijo empleo_formal sa_w_sc
grafico coefs_edad_hijo empleo_formal sa_w_jd
grafico coefs_edad_hijo empleo_formal sa_w_sin
grafico coefs_edad_hijo ingreso_real sa_w_sc
grafico coefs_edad_hijo ingreso_real sa_w_jd
grafico coefs_edad_hijo ingreso_real sa_w_sin

log close
