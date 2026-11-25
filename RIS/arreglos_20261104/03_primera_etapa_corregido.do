*PRIMERA ETAPA - HIJOS DE MADRES V60
* VERSION CORREGIDA (preparada 06/11/2026). Parte de 03_primera_etapa_v60.do (RIS). Cambios: buscar CAMBIO
* Corre DESPUES del 02 (usa uv_tamano.dta)
* Resumen: se arregla la balanceada (if g1), se saca sin 2015, se agrega heterogeneidad por tamaño de UV

clear all

do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
* CAMBIO 1: log nuevo
log using "$est/log_pe_corregido.txt", text replace

*BASE UV AÑO
use "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_uv_v60.dta", clear
count
gduplicates report id_uv_2024 anio

keep if muestra_t1 == 1
gen nunca_tratada = (g1==0)
count
gunique id_uv_2024
sum n_ninos, detail

* CAMBIO 2: tamaño de la UV (del 02)
merge m:1 id_uv_2024 using "$muestra/uv_tamano.dta", keep(master match)
* REVISAR: casi todas deberian ser _merge == 3. Si muchas son 1, avisar (puede ser tipo de variable del id)
tab _merge
drop _merge
tab grande, m

*revisar cuando aparecen las uv
bys id_uv_2024: egen primer_anio = min(anio)
tab primer_anio if anio == primer_anio & g1 > 0 & !missing(g1)


*TENDENCIAS POR AÑO Y COHORTE
preserve
gen matr = tasa_matricula * n_ninos
gcollapse (sum) matr n_ninos (count) n_uv = n_ninos, by(anio g1)
* CAMBIO 3: nombre nuevo
save "$est/tend_pe_corregido.dta", replace
restore


*DUMMIES DE EVENTO
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
tab rel_t1_bin
tab rel_t1_bin, gen(d)
count if missing(d1)


* ESTIMACIONES
* CAMBIO 4: archivo nuevo de coeficientes
capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_pe_corregido.dta", replace

quietly sum tasa_matricula if nunca_tratada == 1 [aw= n_ninos]
local m0w = r(mean)

*Principal
eventstudyinteract tasa_matricula d1-d4 d6-d15 [aw= n_ninos], cohort(g1) control_cohort(nunca_tratada)  absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w tasa_matricula `m0w'
guardarV pe_sa_w_tasa_matricula

* CAMBIO 5: se elimina la estimacion sin 2015

* CAMBIO 6: HETEROGENEIDAD POR TAMAÑO DE UV
quietly sum tasa_matricula if nunca_tratada == 1 & grande == 1 [aw= n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if grande == 1 [aw= n_ninos], cohort(g1) control_cohort(nunca_tratada)  absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_grande tasa_matricula `m0w'
guardarV pe_sa_w_grande_tasa_matricula

quietly sum tasa_matricula if nunca_tratada == 1 & grande == 0 [aw= n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 if grande == 0 [aw= n_ninos], cohort(g1) control_cohort(nunca_tratada)  absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_chica tasa_matricula `m0w'
guardarV pe_sa_w_chica_tasa_matricula


*PANEL BALANCEADO (en tiempo de evento: cohortes 2016-2020, k = -2 a 4)
preserve
keep if g1 == 0 | (inrange(g1, 2016, 2020) & inrange(rel_t1, -2, 4))
tab g1 rel_t1_bin if g1 > 0

quietly sum tasa_matricula if nunca_tratada == 1 [aw= n_ninos]
local m0w = r(mean)
* CAMBIO 7 (ERROR 04/11): se borra "if g1". Dejaba fuera a las nunca tratadas, la estimacion quedaba sin controles
eventstudyinteract tasa_matricula d4 d6-d10 [aw= n_ninos], cohort(g1) control_cohort(nunca_tratada)  absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_bal tasa_matricula `m0w'
guardarV pe_sa_w_bal_tasa_matricula
restore

postclose pf


use "$est/coefs_pe_corregido.dta", clear
* REVISAR: sa_w_bal debe tener N mucho mayor que 1.513 y mas de 221 UV
list modelo k b se N n_uv media_ctr

grafico coefs_pe_corregido tasa_matricula sa_w
grafico coefs_pe_corregido tasa_matricula sa_w_grande
grafico coefs_pe_corregido tasa_matricula sa_w_chica
grafico coefs_pe_corregido tasa_matricula sa_w_bal

log close
