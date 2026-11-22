*30 FERTILIDAD POR ORDEN DE NACIMIENTO: primer hijo, segundo hijo, tercero o mas
* NUEVO (preparado 21/11/2026). Misma muestra y modelo que el 01 corregido (mujeres v60 de 18 a 35 en 2014)
* Resultado = 1 si ESE AÑO tiene su segundo hijo (flujo, como tuvo_hijo). Denominador: TODAS las mujeres
*   tuvo_1ro + tuvo_2do + tuvo_3mas = tuvo_hijo (el efecto de tuvo_hijo se reparte por orden)
* OJO: el orden se calcula con la base de hijos, NO con hijos_total del 09.
*   hijos_total = hijos_pre2014 + nacimientos de los años en que la mujer esta en el RSH.
*   Si entra al RSH en 2018, sus hijos de 2014-2017 no se cuentan y el orden queda mal.

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_orden_extra.txt", text replace


*1. HIJOS NACIDOS ANTES DE CADA AÑO (base de hijos, todos los años)
use rut_inn anio_nac_hijo using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\hijos/hijos_filtrado_2014_2024.dta", clear
drop if missing(anio_nac_hijo)
gen uno = 1
gcollapse (sum) n_nac = uno, by(rut_inn anio_nac_hijo)
* hijos_antes = hijos nacidos ANTES de ese año (los mellizos cuentan 2)
sort rut_inn anio_nac_hijo
by rut_inn: gen hijos_antes = sum(n_nac) - n_nac
keep if inrange(anio_nac_hijo, 2014, 2024)
rename anio_nac_hijo anio
keep rut_inn anio hijos_antes
tempfile orden
save `orden'

* CAMBIO 1: AÑO EN QUE NACE EL SEGUNDO HIJO de cada mujer (base de hijos, todos los años)
use rut_inn anio_nac_hijo using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\hijos/hijos_filtrado_2014_2024.dta", clear
drop if missing(anio_nac_hijo)
sort rut_inn anio_nac_hijo
by rut_inn: gen n_acum = _n
keep if n_acum >= 2
by rut_inn: keep if _n == 1
rename anio_nac_hijo anio_2do
keep rut_inn anio_2do
tempfile anio2
save `anio2'


*2. MUESTRA DE FERTILIDAD (igual que el 01 corregido)
* CAMBIO 2: se agrega hijos_pre2014
pq use rut_inn anio id_uv_2024 tuvo_hijo per_edad g1 muestra_t1 rel_t1 hijos_pre2014 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\bases_muestra/muestra_fertilidad_v60.parquet", clear
duplicates drop rut_inn anio, force
bys rut_inn (anio): gen edad14 = per_edad[1] - (anio[1]- 2014)
keep if inrange(edad14, 18, 35)
keep if muestra_t1 == 1

merge 1:1 rut_inn anio using `orden', keep(master match)
* REVISAR: tuvo_hijo == 1 deberia ser casi siempre _merge == 3, y tuvo_hijo == 0 casi siempre _merge == 1
tab tuvo_hijo _merge
drop _merge

gen tuvo_1ro = (tuvo_hijo == 1 & hijos_antes == 0)
gen tuvo_2do = (tuvo_hijo == 1 & hijos_antes == 1)
gen tuvo_3mas = (tuvo_hijo == 1 & hijos_antes >= 2 & !missing(hijos_antes))
* REVISAR: nacimientos sin orden (tuvo_hijo = 1 sin match en la base de hijos). Deberian ser 0 o muy pocos
count if tuvo_hijo == 1 & missing(hijos_antes)
* REVISAR: la suma de los tres debe ser igual a tuvo_hijo
gen suma = tuvo_1ro + tuvo_2do + tuvo_3mas
tab suma tuvo_hijo
drop suma
* REVISAR Y ANOTAR: nacimientos por orden y año
tabstat tuvo_hijo tuvo_1ro tuvo_2do tuvo_3mas, by(anio) stat(mean sum)

* CAMBIO 3: SEGUNDO HIJO ACUMULADO. ya_tuvo_2do = 0 hasta que nace su segundo hijo, 1 desde ese año
merge m:1 rut_inn using `anio2', keep(master match) nogen
gen ya_tuvo_2do = (anio >= anio_2do & !missing(anio_2do))
* REVISAR: en las de 1 hijo antes de 2014, el segundo no puede haber nacido antes de 2014 (debe dar 0)
count if hijos_pre2014 == 1 & anio_2do < 2014
* REVISAR Y ANOTAR: cuantas mujeres tenian exactamente 1 hijo antes de 2014, y % que ya tuvo el segundo por año
bys rut_inn: gen tag_m = (_n == 1)
tab hijos_pre2014 if tag_m == 1
drop tag_m
tabstat ya_tuvo_2do if hijos_pre2014 == 1, by(anio) stat(mean n)

* CAMBIO 4: colapso UV-año solo de las que tenian exactamente 1 hijo antes de 2014 (se define antes de toda apertura)
preserve
keep if hijos_pre2014 == 1
gcollapse (mean) ya_tuvo_2do per_edad (firstnm) g1 rel_t1 (count) n_mujeres = rut_inn, by(id_uv_2024 anio)
count
gunique id_uv_2024
save "$muestra/orden_2do_acum_extra_uv.dta", replace
restore


*3. COLAPSO A UV-AÑO
gcollapse (mean) tuvo_hijo tuvo_1ro tuvo_2do tuvo_3mas per_edad (firstnm) g1 rel_t1 (count) n_mujeres = rut_inn, by(id_uv_2024 anio)
count
gunique id_uv_2024
save "$muestra/orden_extra_uv.dta", replace

gen nunca_tratada = (g1 == 0)

*TENDENCIAS POR AÑO Y COHORTE (para el nivel previo)
preserve
gen nac1 = tuvo_1ro * n_mujeres
gen nac2 = tuvo_2do * n_mujeres
gen nac3 = tuvo_3mas * n_mujeres
gcollapse (sum) nac1 nac2 nac3 n_mujeres (count) n_uv = n_mujeres, by(anio g1)
save "$est/tend_orden_extra.dta", replace
restore


*DUMMIES DE EVENTO
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin
tab rel_t1_bin, gen(d)
count if missing(d1)


* ESTIMACIONES (mismo modelo que tuvo_hijo en el 01)
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_orden_extra.dta", replace

quietly sum tuvo_1ro if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_1ro d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w tuvo_1ro `m0w'
guardarV orden_tuvo_1ro

quietly sum tuvo_2do if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_2do d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w tuvo_2do `m0w'
guardarV orden_tuvo_2do

quietly sum tuvo_3mas if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tuvo_3mas d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w tuvo_3mas `m0w'
guardarV orden_tuvo_3mas

* CAMBIO 5: SEGUNDO HIJO ACUMULADO, mujeres con exactamente 1 hijo antes de 2014 (mismo modelo)
preserve
use "$muestra/orden_2do_acum_extra_uv.dta", clear
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)
quietly sum ya_tuvo_2do if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ya_tuvo_2do d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_1h14 ya_tuvo_2do `m0w'
guardarV orden_ya_tuvo_2do
restore

postclose pf


use "$est/coefs_orden_extra.dta", clear
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_orden_extra tuvo_1ro sa_w
grafico coefs_orden_extra tuvo_2do sa_w
* CAMBIO 6: grafico del segundo hijo acumulado
grafico coefs_orden_extra ya_tuvo_2do sa_w_1h14

log close
