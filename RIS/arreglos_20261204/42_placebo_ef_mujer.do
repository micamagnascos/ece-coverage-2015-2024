*42 PLACEBO CON EFECTO FIJO DE MUJER (UV FIJA)
* NUEVO (preparado 04/12/2026). PARTE DE UNA COPIA DEL 40_placebo_edad.do (ya escrito). La UV fija se copia del 08a corregido
* Cambios respecto del 40: buscar CAMBIO
* Pregunta: el placebo (mujeres 18-35 en 2014 que nunca tienen hijo menor de 5) sube en empleo e ingreso.
*   ¿Son las MISMAS mujeres las que trabajan mas, o cambio quien vive en la UV?
*   Con EF de mujer sigue subiendo -> las mismas mujeres (barrio o contratacion del jardin)
*   Con EF de mujer baja a cero    -> era composicion (quien vive en la UV)
* MUY LENTO (merges + EF de mujer): va al final de los de la manana

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
* CAMBIO 1: log nuevo (en el 40 era log_placebo_edad)
log using "$est/log_placebo_indm.txt", text replace

* CAMBIO 2: el programa contar cambia (base por mujer, no por UV): cohorte g1_f, y cuenta mujeres distintas
*N POR K: mujeres tratadas por k (k = . son las de control). n_distintas en k = . = mujeres distintas de control
capture program drop contar
program contar
	args nombre
	preserve
	keep if e(sample) == 1
	gen k = anio - g1_f if g1_f > 0
	bys rut_inn: gen tag = (_n == 1)
	gen uno_k = 1
	gcollapse (sum) n = uno_k n_distintas = tag, by(k)
	save "$est/n_k_`nombre'.dta", replace
	restore
end


*1. MUESTRA (igual que el 40)
pq use rut_inn anio id_uv_2024 g1 muestra_t1 rel_t1 per_edad n_hijos_menor5 tuvo_hijo mueve24 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\bases_muestra/muestra_fertilidad_v60.parquet", clear
duplicates drop rut_inn anio, force

*MUESTRA DE FERTILIDAD 18 A 35 EN 2014
bys rut_inn (anio): gen edad14 = per_edad[1] - (anio[1]- 2014)
keep if inrange(edad14, 18, 35)
gunique rut_inn

* CAMBIO 3: se BORRA "keep if muestra_t1 == 1" y el count / gunique que lo siguen.
*   Con EF de mujer NO se corta por muestra_t1 aqui: la UV fija se elige mas abajo (igual que el 08a)

* placebo: 1 si la mujer tiene algun año con hijo menor de 5 (0 = nunca, no puede usar el jardin)
gen hijo5 = (n_hijos_menor5 > 0 & !missing(n_hijos_menor5))
bys rut_inn: egen alguna_h5 = max(hijo5)

* CAMBIO 4: se deja solo el keep. Se BORRAN las lineas de tramo y el tab tramo (aqui no se separa por edad)
keep if alguna_h5 == 0
gunique rut_inn


*2. RENTAS Y COTIZACIONES (igual que el 40)
rename anio year
merge 1:1 year rut_inn using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\rentas/rentas_rut_panelfinal.dta", keepusing(renta_imponible_anual meses_con_renta) keep(master match) nogen
rename year anio

merge 1:1 anio rut_inn using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\cotizaciones/panel_cotizaciones_run_anio.dta", keepusing(monto_dep_anual monto_indep_anual meses_cotizados_total) keep(master match) nogen


*3. OUTCOMES (igual que el 40)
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

* CAMBIO 5: se BORRA desde el "tabstat ... by(tramo)" hasta el final del 40 (colapso, dummies, estimaciones y graficos).
*   Lo que sigue es NUEVO: UV fija COPIADA del 08a corregido (lineas "UV FIJA" y "EVENTO SEGUN FIJA")

*UV FIJA (igual que el 08a corregido)
gen sin_uv = missing(id_uv_2024, muestra_t1)
sort rut_inn sin_uv anio
* OJO: gen double (en float se juntan UV distintas en el cluster)
by rut_inn: gen double uv_fija = id_uv_2024[1]
by rut_inn: gen g1_f = g1[1]
by rut_inn: gen muestra_f = muestra_t1[1]
by rut_inn: gen anio_ent = anio[1]
gen pre_f = (g1_f ==0 | anio_ent < g1_f)
*revisar
tab muestra_f pre_f, m
keep if muestra_f == 1 & pre_f == 1
* REVISAR: cerca de 4.400 UV
gunique uv_fija

* 1 si ese año la mujer vive en una UV distinta a su UV fija. Va ANTES de reemplazar la UV
gen fuera_uv = (id_uv_2024 != uv_fija) if !missing(id_uv_2024)
replace id_uv_2024 = uv_fija
* CAMBIO 6: NUEVO (no esta en el 08a). REVISAR Y ANOTAR: % de años fuera de su UV fija
sum fuera_uv

*EVENTO SEGUN FIJA (igual que el 08a corregido)
gen nunca_f = (g1_f == 0)
gen rel_f = anio - g1_f if g1_f > 0
gen rel_t1_bin = rel_f
replace rel_t1_bin = -5 if rel_f < -5
replace rel_t1_bin = -1 if missing(rel_f)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)
count if missing(d1)


* ESTIMACIONES (igual que el 08a corregido: sin pesos, EF de mujer, cluster uv_fija)
capture postclose pf
* CAMBIO 7: archivo nuevo de coeficientes
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_placebo_indm.dta", replace

* CAMBIO 8: empleo, copiado del 08a con nombres nuevos (sa_indm_sinh5, indm_sinh5_) + contar
quietly sum empleo_formal if nunca_f == 1
local m0 = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_sinh5 empleo_formal `m0'
guardarV indm_sinh5_empleo_formal
contar sa_indm_sinh5_empleo

* CAMBIO 9: ingreso con ceros, igual
quietly sum ingreso_real if nunca_f == 1
local m0 = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15, cohort(g1_f) control_cohort(nunca_f) absorb(rut_inn anio) vce(cluster uv_fija)
guardar sa_indm_sinh5 ingreso_real `m0'
guardarV indm_sinh5_ingreso_real
contar sa_indm_sinh5_ingreso

postclose pf


* CAMBIO 10: graficos nuevos
use "$est/coefs_placebo_indm.dta", clear
* REVISAR: n_uv cerca de 4.400
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_placebo_indm empleo_formal sa_indm_sinh5
grafico coefs_placebo_indm ingreso_real sa_indm_sinh5

log close
