*40 PLACEBO POR EDAD - MUJERES QUE NUNCA TIENEN HIJO MENOR DE 5, SEPARADAS POR EDAD EN 2014
* NUEVO (preparado 04/12/2026). PARTE DE UNA COPIA DEL 28_todas_1835.do (01/12). Cambios: buscar CAMBIO
* Pregunta: ¿el placebo sube solo en las mas jovenes (18-25 en 2014) o parejo (26-35)?
*   solo jovenes -> calza con que el jardin contrata tecnicas/auxiliares jovenes
*   parejo       -> calza mas con algo del barrio
* Nadie sale por edad: 18-35 en 2014 = maximo 45 en 2024
* LENTO (merges con rentas y cotizaciones)

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
* CAMBIO 1: log nuevo (en el 28 era log_todas_1835)
log using "$est/log_placebo_edad.txt", text replace

* CAMBIO 2: programa nuevo para el n por k (no esta en el 28). Escribirlo tal cual
*N POR K: personas tratadas por k (k = . son las de control, suma de todos los años)
capture program drop contar
program contar
	args nombre peso
	preserve
	keep if e(sample) == 1
	gen k = anio - g1 if g1 > 0
	gcollapse (sum) n = `peso', by(k)
	save "$est/n_k_`nombre'.dta", replace
	restore
end


*1. MUESTRA (igual que el 28)
pq use rut_inn anio id_uv_2024 g1 muestra_t1 rel_t1 per_edad n_hijos_menor5 tuvo_hijo mueve24 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\bases_muestra/muestra_fertilidad_v60.parquet", clear
duplicates drop rut_inn anio, force

*MUESTRA DE FERTILIDAD 18 A 35 EN 2014
bys rut_inn (anio): gen edad14 = per_edad[1] - (anio[1]- 2014)
keep if inrange(edad14, 18, 35)
gunique rut_inn

* CAMBIO 3: se BORRA el bloque "CAMBIO 2: TASA DE SALIDA" del 28 (desde "sort rut_inn anio" hasta "drop uv_ant g1_ant muestra_ant")

keep if muestra_t1 == 1
count
gunique rut_inn

* CAMBIO 4: se BORRA el bloque "CAMBIO 3: años de cada mujer en la muestra" del 28 (n_anios_t1 y su tab)

* placebo: 1 si la mujer tiene algun año con hijo menor de 5 (0 = nunca, no puede usar el jardin)
gen hijo5 = (n_hijos_menor5 > 0 & !missing(n_hijos_menor5))
bys rut_inn: egen alguna_h5 = max(hijo5)
* CAMBIO 5: se BORRAN las lineas del 28 que siguen aqui (tag_m, los dos "tab alguna_h5" y "drop tag_m hijo5")

* CAMBIO 6: NUEVO. Solo el placebo y tramo de edad en 2014
keep if alguna_h5 == 0
gen tramo = "joven" if edad14 <= 25
replace tramo = "mayor" if edad14 >= 26
* REVISAR Y ANOTAR: mujeres por tramo (cada mujer una vez)
bys rut_inn: gen tag_m = (_n == 1)
tab tramo if tag_m == 1
drop tag_m


*2. RENTAS Y COTIZACIONES (igual que el 28)
rename anio year
merge 1:1 year rut_inn using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\rentas/rentas_rut_panelfinal.dta", keepusing(renta_imponible_anual meses_con_renta) keep(master match) nogen
rename year anio

merge 1:1 anio rut_inn using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\cotizaciones/panel_cotizaciones_run_anio.dta", keepusing(monto_dep_anual monto_indep_anual meses_cotizados_total) keep(master match) nogen


*3. OUTCOMES (igual que el 28)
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

* CAMBIO 7: se BORRAN las 3 lineas de meses_todas (egen y los dos replace)

* CAMBIO 8: se BORRAN los dos tabstat del 28 y en su lugar va este (por tramo)
* REVISAR: empleo e ingreso por tramo
tabstat empleo_formal ingreso_real per_edad, by(tramo) stat(mean n)

gen uno = 1

* CAMBIO 9: se BORRA todo desde "CAMBIO 4: BASE BALANCEADA" hasta el "restore" de "5. TENDENCIAS" (balanceadas, colapso y tendencias del 28)
* CAMBIO 10: NUEVO. Colapso a UV-año-tramo
gcollapse (mean) empleo_formal ingreso_real per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio tramo)
* REVISAR: mujeres por tramo y año
table anio tramo, statistic(sum n_mujeres)


*DUMMIES DE EVENTO (igual que el 28)
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9, la fila 5 es -1
tab rel_t1_bin
tab rel_t1_bin, gen(d)
count if missing(d1)


* ESTIMACIONES
capture postclose pf
* CAMBIO 11: archivo nuevo de coeficientes (OJO: si queda coefs_todas_1835 se reemplazan los del 01/12)
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_placebo_edad.dta", replace

* CAMBIO 12: se BORRA todo el bloque "A. TODAS LAS MUJERES" del 28. Se deja SOLO el bloque B del placebo, DOS veces (joven y mayor)

* CAMBIO 13: placebo 18 a 25 en 2014. Copia del bloque B: cambiar grupo == "sinh5" por tramo == "joven" y los nombres
quietly sum empleo_formal if nunca_tratada == 1 & tramo == "joven" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if tramo == "joven" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_joven empleo_formal `m0w'
guardarV joven_empleo_formal
contar sa_w_joven_empleo n_mujeres

quietly sum ingreso_real if nunca_tratada == 1 & tramo == "joven" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if tramo == "joven" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_joven ingreso_real `m0w'
guardarV joven_ingreso_real
contar sa_w_joven_ingreso n_mujeres

* CAMBIO 14: placebo 26 a 35 en 2014. Igual al anterior, cambiar "joven" por "mayor"
quietly sum empleo_formal if nunca_tratada == 1 & tramo == "mayor" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if tramo == "mayor" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_mayor empleo_formal `m0w'
guardarV mayor_empleo_formal
contar sa_w_mayor_empleo n_mujeres

quietly sum ingreso_real if nunca_tratada == 1 & tramo == "mayor" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if tramo == "mayor" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_mayor ingreso_real `m0w'
guardarV mayor_ingreso_real
contar sa_w_mayor_ingreso n_mujeres

* CAMBIO 15: se BORRA todo desde "CAMBIO 11: LLEGADAS" hasta el ultimo "restore" del PLACEBO BALANCEADO (llegadas, salidas y balanceados)

postclose pf


* CAMBIO 16: archivo y graficos nuevos (se borran los graficos del 28)
use "$est/coefs_placebo_edad.dta", clear
* REVISAR: N y n_uv de cada modelo
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_placebo_edad empleo_formal sa_w_joven
grafico coefs_placebo_edad empleo_formal sa_w_mayor
grafico coefs_placebo_edad ingreso_real sa_w_joven
grafico coefs_placebo_edad ingreso_real sa_w_mayor

log close
