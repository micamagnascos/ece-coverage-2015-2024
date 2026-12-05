*41 PRIMERA ETAPA (Y EMPLEO) SIN LAS VECINAS EN EL CONTROL
* NUEVO (preparado 04/12/2026). PARTE DE UNA COPIA DEL 31_vecinas_extra.do (23/11). Cambios: buscar CAMBIO
* Pregunta: si las UV control pegadas a una tratada tambien reciben niños del jardin nuevo, el control queda
* "contaminado" y el efecto se ve mas chico. Aqui se sacan del control las UV nunca tratadas que tienen
* alguna vecina tratada (g1_vec > 0). Se espera un efecto igual o algo MAYOR que el principal
* Modelo: el PRINCIPAL (tratadas vs nunca tratadas), no el de vecinas
* Rapido: usa bases UV-año ya guardadas (primera_etapa_panel_uv_v60, lab_corregido_uv y g1_vecina_uv del 31)

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
* CAMBIO 1: se BORRA la linea "global cob ..." (no se usa)
capture log close
* CAMBIO 2: log nuevo (en el 31 era log_vecinas_extra)
log using "$est/log_pe_sin_vecinas.txt", text replace

* CAMBIO 3: programa nuevo para el n por k. Escribirlo tal cual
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

* CAMBIO 4: se BORRAN las secciones 1 y 2 del 31 (desde "*1. AÑO EN QUE CADA UV" hasta "save ... g1_vecina_uv.dta").
*   g1_vecina_uv.dta ya existe (lo guardo el 31 el 23/11)

capture postclose pf
* CAMBIO 5: el postfile se sube aqui (en el 31 estaba en la seccion 3) y tiene nombre nuevo
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_sin_vecinas.dta", replace


*1. PRIMERA ETAPA
use "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_uv_v60.dta", clear
* CAMBIO 6: se borra "& g1 == 0" (aqui van tratadas Y control)
keep if muestra_t1 == 1
merge m:1 id_uv_2024 using "$muestra/g1_vecina_uv.dta", keep(master match)
* REVISAR: casi todas _merge == 3 (las 1 son UV sin vecinas)
tab _merge
drop _merge
replace g1_vec = 0 if missing(g1_vec)
* CAMBIO 7: NUEVO. Contar y sacar del control las que tienen vecina tratada
* REVISAR Y ANOTAR: UV control con vecina tratada (cerca de 920) y sin (cerca de 3.136)
gunique id_uv_2024 if g1 == 0 & g1_vec > 0
gunique id_uv_2024 if g1 == 0 & g1_vec == 0
drop if g1 == 0 & g1_vec > 0
gunique id_uv_2024

* CAMBIO 8: se BORRA el "tab g1_vec if anio == 2016" y las 6 lineas de nunca_v / rel_v / rel_t1_bin del 31.
*   En su lugar van estas (las del modelo principal, con g1 y rel_t1)
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9, la fila 5 es -1
tab rel_t1_bin
tab rel_t1_bin, gen(d)

* CAMBIO 9: se BORRA el bloque de tendencias (preserve ... restore) y el postfile de aqui (se subio arriba)

* CAMBIO 10: estimacion con el modelo principal: cohort(g1) control_cohort(nunca_tratada), nombres sa_w_sinvec + contar
quietly sum tasa_matricula if nunca_tratada == 1 [aw= n_ninos]
local m0w = r(mean)
eventstudyinteract tasa_matricula d1-d4 d6-d15 [aw= n_ninos], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_sinvec tasa_matricula `m0w'
guardarV sinvec_tasa_matricula
contar sa_w_sinvec_matricula n_ninos


*2. EMPLEO E INGRESO DE LAS MADRES (base UV-año del 02 corregido)
use "$muestra/lab_corregido_uv.dta", clear
* CAMBIO 11: se BORRA "keep if g1 == 0" (aqui van tratadas Y control)
merge m:1 id_uv_2024 using "$muestra/g1_vecina_uv.dta", keep(master match)
tab _merge
drop _merge
replace g1_vec = 0 if missing(g1_vec)
* CAMBIO 12: NUEVO. Sacar del control las que tienen vecina tratada (igual que arriba)
drop if g1 == 0 & g1_vec > 0
gunique id_uv_2024

* CAMBIO 13: igual que el CAMBIO 8 (dummies del modelo principal)
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)

* CAMBIO 14: se BORRA el bloque de tendencias (preserve ... restore)

* CAMBIO 15: estimaciones con el modelo principal, nombres sa_w_sinvec + contar
quietly sum empleo_formal if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_sinvec empleo_formal `m0w'
guardarV sinvec_empleo_formal
contar sa_w_sinvec_empleo n_mujeres

quietly sum ingreso_real if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_sinvec ingreso_real `m0w'
guardarV sinvec_ingreso_real
contar sa_w_sinvec_ingreso n_mujeres

postclose pf


* CAMBIO 16: archivo y graficos nuevos
use "$est/coefs_sin_vecinas.dta", clear
* REVISAR: n_uv = tratadas + cerca de 3.136 control
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_sin_vecinas tasa_matricula sa_w_sinvec
grafico coefs_sin_vecinas empleo_formal sa_w_sinvec
grafico coefs_sin_vecinas ingreso_real sa_w_sinvec

log close
