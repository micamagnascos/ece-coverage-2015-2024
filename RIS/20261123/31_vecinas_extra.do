*31 EFECTO EN LAS UV VECINAS: ¿sube la matricula (y el empleo) en las UV SIN jardin cuando abre uno en una UV pegada?
* NUEVO (preparado 21/11/2026)
* Muestra: solo UV nunca tratadas (sin jardin en 2014 y sin apertura propia, g1 = 0)
* "Tratamiento": primer año en que alguna UV pegada recibe su primer jardin, es decir, se vuelve tratada (g1_vec)
* Control: UV nunca tratadas sin ninguna vecina tratada (g1_vec = 0)
* Necesita pares_vecinas_uv.dta (lista UV - UV pegada, solo geografia) en la carpeta cobertura
* Usa bases UV-año que ya guardaron el 03 y el 02 corregidos (rapido)

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
global cob "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\cobertura"
capture log close
log using "$est/log_vecinas_extra.txt", text replace


*1. AÑO EN QUE CADA UV RECIBE SU PRIMER JARDIN (= el tratamiento principal, g1 > 0)
* CAMBIO 1: antes era cualquier jardin nuevo (n_total > stock_base). Ahora solo las UV tratadas: la vecina "se vuelve tratada"
use t_id_uv_ca anio g1 muestra_t1 using "$cob/base_cobertura_cp.dta", clear
keep if muestra_t1 == 1 & g1 > 0 & !missing(g1)
gcollapse (firstnm) anio_abre = g1, by(t_id_uv_ca)
rename t_id_uv_ca id_vecina
* REVISAR: 319 UV (base corregida). Si da 447 es la base antigua: AVISAR
count
tab anio_abre
tempfile abre
save `abre'

*2. PRIMER AÑO EN QUE ABRE UN JARDIN EN ALGUNA VECINA
use "$cob/pares_vecinas_uv.dta", clear
* REVISAR: 39.896 pares
count
merge m:1 id_vecina using `abre', keep(master match) nogen
gcollapse (min) g1_vec = anio_abre, by(id_uv_2024)
replace g1_vec = 0 if missing(g1_vec)
save "$muestra/g1_vecina_uv.dta", replace


*3. PRIMERA ETAPA EN LAS VECINAS
use "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_uv_v60.dta", clear
keep if muestra_t1 == 1 & g1 == 0
merge m:1 id_uv_2024 using "$muestra/g1_vecina_uv.dta", keep(master match)
* REVISAR: casi todas _merge == 3 (las 1 son UV sin vecinas, quedan como control)
tab _merge
drop _merge
replace g1_vec = 0 if missing(g1_vec)
* CAMBIO 2: numeros locales con la definicion nueva
* REVISAR Y ANOTAR: UV por año en que la vecina se vuelve tratada (local: 3.243 sin vecina tratada, 187 en 2015, 156 en 2016, 205 en 2017...)
tab g1_vec if anio == 2016

gen nunca_v = (g1_vec == 0)
gen rel_v = anio - g1_vec if g1_vec > 0
gen rel_t1_bin = rel_v
replace rel_t1_bin = -5 if rel_v < -5
replace rel_t1_bin = -1 if missing(rel_v)
* REVISAR: 15 valores de -5 a 9, la fila 5 es -1
tab rel_t1_bin
tab rel_t1_bin, gen(d)

*tendencias (nivel previo)
preserve
gen matr = tasa_matricula * n_ninos
gcollapse (sum) matr n_ninos (count) n_uv = n_ninos, by(anio g1_vec)
save "$est/tend_pe_vec_extra.dta", replace
restore

capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_vec_extra.dta", replace

quietly sum tasa_matricula if nunca_v == 1 [aw= n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 [aw= n_ninos], cohort(g1_vec) control_cohort(nunca_v) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_vec tasa_matricula `m0w'
guardarV vec_tasa_matricula


*4. EMPLEO E INGRESO DE LAS MADRES EN LAS VECINAS (base UV-año del 02 corregido)
use "$muestra/lab_corregido_uv.dta", clear
keep if g1 == 0
merge m:1 id_uv_2024 using "$muestra/g1_vecina_uv.dta", keep(master match)
tab _merge
drop _merge
replace g1_vec = 0 if missing(g1_vec)
tab g1_vec if anio == 2016

gen nunca_v = (g1_vec == 0)
gen rel_v = anio - g1_vec if g1_vec > 0
gen rel_t1_bin = rel_v
replace rel_t1_bin = -5 if rel_v < -5
replace rel_t1_bin = -1 if missing(rel_v)
tab rel_t1_bin
tab rel_t1_bin, gen(d)

*tendencias (nivel previo)
preserve
gen emp = empleo_formal * n_mujeres
gen ing = ingreso_real * n_mujeres
gcollapse (sum) emp ing n_mujeres (count) n_uv = n_mujeres, by(anio g1_vec)
save "$est/tend_lab_vec_extra.dta", replace
restore

quietly sum empleo_formal if nunca_v == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 [aw= n_mujeres], cohort(g1_vec) control_cohort(nunca_v) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_vec empleo_formal `m0w'
guardarV vec_empleo_formal

quietly sum ingreso_real if nunca_v == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 [aw= n_mujeres], cohort(g1_vec) control_cohort(nunca_v) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_vec ingreso_real `m0w'
guardarV vec_ingreso_real

postclose pf


use "$est/coefs_vec_extra.dta", clear
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_vec_extra tasa_matricula sa_vec
grafico coefs_vec_extra empleo_formal sa_vec

log close
