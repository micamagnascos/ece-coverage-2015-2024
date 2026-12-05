*43 ENTRADAS A LA MUESTRA DE MADRES COMO RESULTADO
* NUEVO (preparado 04/12/2026, recortado 05/12: solo entradas). Se escribe entero (es corto)
* Pregunta: ¿entran mas madres nuevas a la UV cuando abre el jardin? (por ejemplo, se inscriben al RSH para postular)
* entra = 1 el primer año en que la madre esta en la muestra. 2014 no cuenta (todas "entran")
* OJO al leerlo: incluye las que entran al cumplir 18 por el corte de edad de la base (medido 05/12)
* Rapido: lee el parquet laboral con 6 variables

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
* CAMBIO 1: log nuevo
log using "$est/log_entradas.txt", text replace

* CAMBIO 2: programa contar, IGUAL al del 41 (copiar de ahi)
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


* CAMBIO 3: base laboral, solo 6 variables
pq use rut_inn anio id_uv_2024 g1 rel_t1 muestra_t1 using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear
keep if muestra_t1 == 1

* CAMBIO 4: año en que entra cada madre
bys rut_inn: egen anio_entra = min(anio)
gen entra = (anio == anio_entra)
drop if anio == 2014
* REVISAR Y ANOTAR: % que entra por año (2022 deberia ser el mas alto, cerca de 13%)
tabstat entra, by(anio) stat(mean sum)

* CAMBIO 5: tasa de entrada por UV-año, en %
gen uno = 1
gcollapse (mean) tasa_entrada = entra (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
replace tasa_entrada = 100 * tasa_entrada

* CAMBIO 6: sin la cohorte 2015. Los datos de entrada parten en 2015, asi que esa cohorte no tiene k = -1
drop if g1 == 2015

*DUMMIES (igual que el 41)
gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 14 valores de -5 a 8, la fila 5 es -1 (sin la cohorte 2015 no hay k = 9)
tab rel_t1_bin
tab rel_t1_bin, gen(d)

capture postclose pf
* CAMBIO 7: archivo nuevo de coeficientes
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_entradas.dta", replace

* CAMBIO 8: OJO d6-d14 (no d15), porque sin la cohorte 2015 hay 14 dummies. Sin covariables
quietly sum tasa_entrada if nunca_tratada == 1 [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract tasa_entrada d1-d4 d6-d14 [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_ent tasa_entrada `m0w'
guardarV ent_tasa_entrada
contar sa_ent_tasa_entrada n_mujeres

postclose pf

use "$est/coefs_entradas.dta", clear
* REVISAR: N, n_uv (sin las UV de la cohorte 2015) y media_ctr (en %)
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_entradas tasa_entrada sa_ent

log close
