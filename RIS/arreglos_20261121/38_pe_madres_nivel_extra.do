*38 PRIMERA ETAPA EN LAS MADRES DE LA MUESTRA LABORAL, POR NIVEL
* NUEVO (preparado 23/11/2026). Copia del 36: mismas madres, mismo modelo. Lo distinto va marcado con CAMBIO
* Resultado por madre-año (dos):
*   matric_sc = 1 si la madre tiene algun hijo de 0 a 2 matriculado ese año (sala cuna), 0 si no
*   matric_jd = 1 si la madre tiene algun hijo de 3 a 4 matriculado ese año (jardin), 0 si no
*   (0 tambien si ese año no tiene hijo de esa edad: igual que en el 36, la madre sigue en la muestra)
* Resultado UV-año: % de madres de la muestra laboral de la UV con hijo matriculado en sala cuna / en jardin

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
* CAMBIO 1: log con otro nombre
log using "$est/log_pe_madres_nivel_extra.txt", text replace


*1. MATRICULA POR MADRE-AÑO Y NIVEL
* CAMBIO 2: se agrega anio_nac_hijo (para la edad del niño)
use rut_inn run_alu_inn anio anio_nac_hijo matriculado using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_v60.dta", clear
* CAMBIO 3: se guarda tambien el año de nacimiento del niño
gcollapse (max) matriculado (firstnm) anio_nac_hijo, by(rut_inn run_alu_inn anio)
* CAMBIO 4: edad y nivel de cada niño (igual que el 37)
gen edad = anio - anio_nac_hijo
* REVISAR: solo 0 a 4
tab edad
gen h02 = inrange(edad, 0, 2)
gen h34 = inrange(edad, 3, 4)
gen sc = matriculado * h02
gen jd = matriculado * h34
* CAMBIO 5: por madre-año, con 1 si alguno de sus hijos de esa edad esta matriculado
gcollapse (max) matric_sc = sc matric_jd = jd tiene_h02 = h02 tiene_h34 = h34, by(rut_inn anio)
tempfile mat_madre
save `mat_madre'


*2. MUESTRA LABORAL (igual que el 36)
pq use rut_inn anio id_uv_2024 g1 muestra_t1 rel_t1 per_edad using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear
keep if muestra_t1 == 1
count

merge m:1 rut_inn anio using `mat_madre', keep(master match)
tab _merge
drop _merge
* CAMBIO 6: sin hijo de esa edad = 0
replace matric_sc = 0 if missing(matric_sc)
replace matric_jd = 0 if missing(matric_jd)
replace tiene_h02 = 0 if missing(tiene_h02)
replace tiene_h34 = 0 if missing(tiene_h34)

* CAMBIO 7: REVISAR Y ANOTAR: % de madre-años con hijo de 0-2 y de 3-4, y % con hijo matriculado en cada nivel
tab anio tiene_h02, row nofreq
tab anio tiene_h34, row nofreq
tab anio matric_sc, row nofreq
tab anio matric_jd, row nofreq
* REVISAR: no puede haber matriculadas sin hijo de esa edad (los dos deben dar 0)
count if matric_sc == 1 & tiene_h02 == 0
count if matric_jd == 1 & tiene_h34 == 0

gen uno = 1


*3. COLAPSO A UV-AÑO
* CAMBIO 8: dos tasas
gcollapse (mean) tasa_madres_sc = matric_sc tasa_madres_jd = matric_jd tiene_h02 tiene_h34 per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
count
gunique id_uv_2024
* REVISAR: n_mujeres igual al del 36
sum n_mujeres
* CAMBIO 9: base con otro nombre
save "$muestra/pe_madres_nivel_extra_uv.dta", replace

gen nunca_tratada = (g1 == 0)

*TENDENCIAS POR AÑO Y COHORTE (nivel previo para leer el efecto)
* CAMBIO 10: numeradores de cada nivel, archivo con otro nombre
preserve
gen madres_sc = tasa_madres_sc * n_mujeres
gen madres_jd = tasa_madres_jd * n_mujeres
gen n_h02 = tiene_h02 * n_mujeres
gen n_h34 = tiene_h34 * n_mujeres
gcollapse (sum) madres_sc madres_jd n_h02 n_h34 n_mujeres (count) n_uv = n_mujeres, by(anio g1)
save "$est/tend_pe_madres_nivel_extra.dta", replace
restore


*DUMMIES DE EVENTO
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)


*ESTIMACION (igual que el 36)
capture postclose pf
* CAMBIO 11: archivo de coeficientes con otro nombre
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_pe_madres_nivel_extra.dta", replace

* CAMBIO 12: sala cuna
quietly sum tasa_madres_sc if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tasa_madres_sc d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w tasa_madres_sc `m0w'
guardarV pe_madres_sc

* CAMBIO 13: jardin
quietly sum tasa_madres_jd if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tasa_madres_jd d1-d4 d6-d15 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w tasa_madres_jd `m0w'
guardarV pe_madres_jd

postclose pf


* CAMBIO 14: archivo y graficos con otro nombre
use "$est/coefs_pe_madres_nivel_extra.dta", clear
* REVISAR: N y n_uv iguales a los del 36
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_pe_madres_nivel_extra tasa_madres_sc sa_w
grafico coefs_pe_madres_nivel_extra tasa_madres_jd sa_w

log close
