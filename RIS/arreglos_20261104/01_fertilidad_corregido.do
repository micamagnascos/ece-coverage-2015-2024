*FERTILIDAD - MUJERES V60 DE 18 A 35 AÑOS EN 2014
* VERSION CORREGIDA (preparada 06/11/2026). Parte de 01_fertilidad_cw.do (RIS 02/11). Cambios: buscar CAMBIO
* Corre DESPUES del 02 (usa uv_tamano.dta)
* Resumen de cambios:
*   - la muestra principal es 18-35 en 2014 (antes sa_w_e14; ahora se llama sa_w). Se elimina la de 18-49 y todo lo sin 2015
*   - es_madre = 1 si tiene algun hijo (acumulada)
*   - mudanzas: tasa_llegada, tasa_salida, ln_n_mujeres
*   - heterogeneidad por tamaño de UV en tuvo_hijo

clear all

do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
* CAMBIO 1: log nuevo
log using "$est/log_fert_corregido.txt", text replace

* CAMBIO 2: se agrega mueve24
pq use rut_inn anio id_uv_2024 tuvo_hijo per_edad g1 muestra_t1 rel_t1 nac_acum hijos_total hijos_pre2014 mueve24 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\bases_muestra/muestra_fertilidad_v60.parquet", clear
count
tab anio

duplicates drop rut_inn anio, force

*edad en 2014
bys rut_inn (anio): gen edad14 = per_edad[1] - (anio[1]- 2014)

* CAMBIO 3: solo mujeres de 18 a 35 en 2014 (muestra principal). Se elimina la muestra de 18 a 49
keep if inrange(edad14, 18, 35)
gunique rut_inn

* CAMBIO 4: es madre = 1 si tiene algun hijo (antes de 2014 o desde que aparece)
gen es_madre = (hijos_total > 0) if !missing(hijos_total)
tab anio es_madre, row


* CAMBIO 5: UV del año anterior, para la tasa de salida. Va ANTES de quedarse con muestra_t1
sort rut_inn anio
by rut_inn: gen double uv_ant = id_uv_2024[_n-1] if _n > 1
by rut_inn: gen g1_ant = g1[_n-1] if _n > 1
by rut_inn: gen muestra_ant = muestra_t1[_n-1] if _n > 1

preserve
keep if muestra_ant == 1 & !missing(mueve24)
gcollapse (mean) tasa_salida = mueve24 (count) n_salida = mueve24 (firstnm) g1 = g1_ant, by(uv_ant anio)
rename uv_ant id_uv_2024
count
save "$muestra/salidas_fert_uv_corregido.dta", replace
restore


keep if muestra_t1 == 1

*años de cada mujer dentro de la muestra
bys rut_inn: gen n_anios_t1 = _N
bys rut_inn: gen tag_m = (_n == 1)
tab n_anios_t1 if tag_m == 1
drop tag_m


*MUESTRA BALANCEADA (18-35 en 2014, los 11 años)
preserve
keep if n_anios_t1 == 11
gunique rut_inn
* CAMBIO 6: se agrega es_madre
gcollapse (mean) edad14 tuvo_hijo nac_acum hijos_total hijos_pre2014 es_madre per_edad (firstnm) g1 rel_t1 (count) n_mujeres = rut_inn, by(id_uv_2024 anio)
count
gunique id_uv_2024
save "$muestra/fert_corregido_bal_uv.dta", replace
restore


*Base por submuestras segun hijos antes de 2014
preserve
gen grupo_h = min(hijos_pre2014, 2)
tab grupo_h
gcollapse (mean) edad14 tuvo_hijo nac_acum hijos_total hijos_pre2014 per_edad (firstnm) g1 rel_t1 (count) n_mujeres = rut_inn, by(id_uv_2024 anio grupo_h)
count
save "$muestra/fert_corregido_hijos_uv.dta", replace
restore


*COLAPSO A UV AÑO (muestra principal)
* CAMBIO 7: se agregan es_madre y tasa_llegada
gcollapse (mean) edad14 tuvo_hijo nac_acum hijos_total hijos_pre2014 es_madre per_edad tasa_llegada = mueve24 (firstnm) g1 rel_t1 (count) n_mujeres = rut_inn n_llegada = mueve24, by(id_uv_2024 anio)
count
gunique id_uv_2024
gen ln_n_mujeres = ln(n_mujeres)
save "$muestra/fert_corregido_uv.dta", replace

* CAMBIO 8: tamaño de la UV (del 02)
merge m:1 id_uv_2024 using "$muestra/uv_tamano.dta", keep(master match)
* REVISAR: casi todas deberian ser _merge == 3
tab _merge
drop _merge

gen nunca_tratada = (g1 == 0)


*TENDENCIAS POR AÑO Y COHORTE
preserve
gen nac = tuvo_hijo * n_mujeres
gcollapse (sum) nac n_mujeres (count) n_uv = n_mujeres, by(anio g1)
* CAMBIO 9: nombre nuevo (ahora es la muestra 18-35 en 2014)
save "$est/tend_fert_corregido.dta", replace
restore


*DUMMIES DE EVENTO
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin
tab rel_t1_bin, gen(d)
count if missing(d1)



* ESTIMACIONES
* CAMBIO 10: archivo nuevo de coeficientes. sa_w = 18-35 en 2014 (antes sa_w_e14)
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_fert_corregido.dta", replace

*tasa de natalidad
quietly sum tuvo_hijo if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w tuvo_hijo `m0w'
guardarV fert_sa_w_tuvo_hijo

*nacimientos acumulados
quietly sum nac_acum if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w nac_acum `m0w'
guardarV fert_sa_w_nac_acum

*total de hijos
quietly sum hijos_total if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract hijos_total d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w hijos_total `m0w'
guardarV fert_sa_w_hijos_total

*hijos antes de 2014 (placebo)
quietly sum hijos_pre2014 if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract hijos_pre2014 d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w hijos_pre2014 `m0w'
guardarV fert_sa_w_hijos_pre2014

* CAMBIO 11: es madre
quietly sum es_madre if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract es_madre d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w es_madre `m0w'
guardarV fert_sa_w_es_madre


* CAMBIO 12: MUDANZAS (robustez). Sin covariables
quietly sum tasa_llegada if nunca_tratada == 1 [aw= n_llegada]
local m0w = r(mean)
eventstudyinteract tasa_llegada d1-d4 d6-d15 [aw= n_llegada], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov tasa_llegada `m0w'
guardarV fert_sa_mov_tasa_llegada

quietly sum ln_n_mujeres if nunca_tratada == 1
local m0 = r(mean)
eventstudyinteract ln_n_mujeres d1-d4 d6-d15, cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_mov ln_n_mujeres `m0'
guardarV fert_sa_mov_ln_n_mujeres


* CAMBIO 13: HETEROGENEIDAD POR TAMAÑO DE UV
quietly sum tuvo_hijo if nunca_tratada == 1 & grande == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grande == 1 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_grande tuvo_hijo `m0w'
guardarV fert_sa_w_grande_tuvo_hijo

quietly sum tuvo_hijo if nunca_tratada == 1 & grande == 0 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grande == 0 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_chica tuvo_hijo `m0w'
guardarV fert_sa_w_chica_tuvo_hijo



* CAMBIO 14: TASA DE SALIDA (base aparte, por UV de origen)
preserve
use "$muestra/salidas_fert_uv_corregido.dta", clear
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
guardarV fert_sa_mov_tasa_salida
restore



*BALANCEADA
preserve
use "$muestra/fert_corregido_bal_uv.dta", clear
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin, gen(d)

quietly sum tuvo_hijo if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada)  absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal tuvo_hijo `m0w'
guardarV fert_sa_w_bal_tuvo_hijo

quietly sum nac_acum if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada)  absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal nac_acum `m0w'
guardarV fert_sa_w_bal_nac_acum

quietly sum hijos_total if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract hijos_total d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada)  absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal hijos_total `m0w'
guardarV fert_sa_w_bal_hijos_total

quietly sum hijos_pre2014 if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract hijos_pre2014 d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal hijos_pre2014 `m0w'
guardarV fert_sa_w_bal_hijos_pre2014

* CAMBIO 15: es madre, balanceada
quietly sum es_madre if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract es_madre d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal es_madre `m0w'
guardarV fert_sa_w_bal_es_madre

restore


*SUBMUESTRAS segun hijos antes de 2014 (exploratorio, igual que antes)
preserve
use "$muestra/fert_corregido_hijos_uv.dta", clear
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin, gen(d)

quietly sum tuvo_hijo if nunca_tratada == 1 & grupo_h == 0 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grupo_h == 0 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_h0 tuvo_hijo `m0w'
guardarV fert_sa_w_h0_tuvo_hijo

quietly sum tuvo_hijo if nunca_tratada == 1 & grupo_h == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grupo_h == 1 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_h1 tuvo_hijo `m0w'
guardarV fert_sa_w_h1_tuvo_hijo

quietly sum tuvo_hijo if nunca_tratada == 1 & grupo_h == 2 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_hijo d1-d4 d6-d15 if grupo_h == 2 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_h2 tuvo_hijo `m0w'
guardarV fert_sa_w_h2_tuvo_hijo

quietly sum nac_acum if nunca_tratada == 1 & grupo_h == 0 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15 if grupo_h == 0 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_h0 nac_acum `m0w'
guardarV fert_sa_w_h0_nac_acum

quietly sum nac_acum if nunca_tratada == 1 & grupo_h == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15 if grupo_h == 1 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_h1 nac_acum `m0w'
guardarV fert_sa_w_h1_nac_acum

quietly sum nac_acum if nunca_tratada == 1 & grupo_h == 2 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract nac_acum d1-d4 d6-d15 if grupo_h == 2 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_h2 nac_acum `m0w'
guardarV fert_sa_w_h2_nac_acum

restore

postclose pf



use "$est/coefs_fert_corregido.dta", clear

grafico coefs_fert_corregido tuvo_hijo sa_w
grafico coefs_fert_corregido nac_acum sa_w
grafico coefs_fert_corregido es_madre sa_w
grafico coefs_fert_corregido hijos_total sa_w
grafico coefs_fert_corregido hijos_pre2014 sa_w

grafico coefs_fert_corregido tasa_llegada sa_mov
grafico coefs_fert_corregido tasa_salida sa_mov
grafico coefs_fert_corregido ln_n_mujeres sa_mov

grafico coefs_fert_corregido tuvo_hijo sa_w_grande
grafico coefs_fert_corregido tuvo_hijo sa_w_chica

grafico coefs_fert_corregido tuvo_hijo sa_w_bal
grafico coefs_fert_corregido nac_acum sa_w_bal
grafico coefs_fert_corregido es_madre sa_w_bal

grafico coefs_fert_corregido tuvo_hijo sa_w_h0
grafico coefs_fert_corregido tuvo_hijo sa_w_h1
grafico coefs_fert_corregido tuvo_hijo sa_w_h2

log close
