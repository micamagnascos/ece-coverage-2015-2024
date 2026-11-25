*34 JUNTAR TODO PARA LA EXTRACCION - ESTIMACIONES EXTRA
* NUEVO (preparado 21/11/2026, actualizado 23/11). Igual que el 26 corregido. Corre AL FINAL, cuando terminaron 28 a 33 y 35 a 38
*   coefs_extra     : todos los coeficientes Sun-Abraham (columna "archivo" = de que do-file viene)
*   V_extra         : todas sus matrices V (columna "nombre" = que modelo; "fila" = fila de la matriz)
*   coefs_cs_extra  : coeficientes Callaway-Sant'Anna del 32 B (otro formato: columna "termino" en vez de k)
*   V_cs_extra      : sus matrices V
*   desc_extra_todo : descriptivas y tendencias (columna "archivo")
* Si falta algun archivo, el log dice "FALTA: ..." y sigue. REVISAR el log antes de extraer

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_juntar_extra.txt", text replace


*1. COEFICIENTES SUN-ABRAHAM (9 archivos)
* CAMBIO 1: se agregan coefs_sup_extra (35), coefs_pe_madres_extra (36) y coefs_pe_nivel_extra (37)
clear
gen str40 archivo = ""
* CAMBIO 8: se agrega coefs_pe_madres_nivel_extra (38), en la linea de abajo del foreach
foreach a in coefs_todas_extra coefs_trab14_extra coefs_orden_extra coefs_vec_extra coefs_robustez_extra coefs_sup_extra coefs_pe_madres_extra coefs_pe_nivel_extra ///
	coefs_pe_madres_nivel_extra {
	capture confirm file "$est/`a'.dta"
	if _rc {
		display "FALTA: `a'"
		continue
	}
	append using "$est/`a'.dta"
	replace archivo = "`a'" if missing(archivo)
}
* CAMBIO 2: filas esperadas nuevas
* REVISAR: 627 filas = 37 modelos x 15 filas (k -5 a 9) + 6 modelos x 12 filas (k -5 a 6: mov18)
*   28: 204 (12 x 15 + 2 x 12) | 29: 75 | 30: 60 | 31: 45 | 32 A: 48 (4 x 12) | 35: 120 | 36: 15 | 37: 30 | 38: 30
*   (si se omitio el EF mujer del 29: 612 filas)
tab archivo
tab modelo archivo
count
save "$est/coefs_extra.dta", replace
export delimited using "$est/coefs_extra.csv", replace


*2. MATRICES V SUN-ABRAHAM (43)
* CAMBIO 3: lista nueva (28 ampliado, 29 rehecho, 30 con ya_tuvo_2do, 32 sin ever_, 35, 36 y 37 nuevos)
clear
gen str40 nombre = ""
* CAMBIO 9: se agregan pe_madres_sc y pe_madres_jd (38), al final de la lista
foreach v in todas_empleo_formal todas_ingreso_real todas_meses_todas todas_tuvo_hijo todas_n_hijos_menor5 todas_ln_n_mujeres ///
	sinh5_empleo_formal sinh5_ingreso_real mov18_todas_tasa_llegada mov18_todas_tasa_salida ///
	bal_todas_empleo_formal bal_todas_ingreso_real bal_todas_meses_todas bal_todas_tuvo_hijo ///
	tr14_ingreso_real tr14_empleo_formal tr14m12_ingreso_real notr14_empleo_formal indm_tr14_ingreso_real ///
	orden_tuvo_1ro orden_tuvo_2do orden_tuvo_3mas orden_ya_tuvo_2do ///
	vec_tasa_matricula vec_empleo_formal vec_ingreso_real ///
	mov18_lab_tasa_llegada mov18_lab_tasa_salida mov18_fert_tasa_llegada mov18_fert_tasa_salida ///
	sup_g_tasa_matricula sup_c_tasa_matricula sup_g_empleo_formal sup_c_empleo_formal ///
	sup_g_ingreso_real sup_c_ingreso_real sup_g_tuvo_hijo sup_c_tuvo_hijo ///
	pe_madres_tasa_madres_matric pe_salacuna_tasa_matricula pe_jardin_tasa_matricula ///
	pe_madres_sc pe_madres_jd {
	capture confirm file "$est/V_`v'.dta"
	if _rc {
		display "FALTA: V_`v'"
		continue
	}
	append using "$est/V_`v'.dta"
	replace nombre = "`v'" if missing(nombre)
}
gen orden = _n
bys nombre (orden): gen fila = _n
drop orden
* REVISAR: 43 nombres; 37 con 14 filas y 6 (los mov18_) con 11 filas -> 584 filas
*   (si se omitio el EF mujer del 29: 42 nombres y 570 filas)
tab nombre
count
save "$est/V_extra.dta", replace
export delimited using "$est/V_extra.csv", replace


* CAMBIO 4: CALLAWAY-SANT'ANNA (32 B), formato propio
*3. COEFICIENTES CS: ya vienen juntos del 32
use "$est/coefs_cs_notyet_extra.dta", clear
* REVISAR: 4 outcomes; cada uno con Pre_avg, Post_avg, Tm5 a Tm1 (o Tm2) y Tp0 a Tp6. ANOTAR filas
tab termino outcome
count
export delimited using "$est/coefs_cs_extra.csv", replace

*4. MATRICES V CS (4)
clear
gen str40 nombre = ""
foreach v in notyet_tasa_matricula notyet_empleo_formal notyet_ingreso_real notyet_tuvo_hijo {
	capture confirm file "$est/V_cs_`v'.dta"
	if _rc {
		display "FALTA: V_cs_`v'"
		continue
	}
	append using "$est/V_cs_`v'.dta"
	replace nombre = "`v'" if missing(nombre)
}
gen orden = _n
bys nombre (orden): gen fila = _n
drop orden
* REVISAR: 4 nombres, cada uno con tantas filas como terminos en coefs_cs (ANOTAR)
tab nombre
count
save "$est/V_cs_extra.dta", replace
export delimited using "$est/V_cs_extra.csv", replace


*5. DESCRIPTIVAS Y TENDENCIAS (9 archivos)
* CAMBIO 6: se agregan tend_pe_madres_extra (36) y tend_pe_nivel_extra (37)
clear
gen str40 archivo = ""
* CAMBIO 10: se agrega tend_pe_madres_nivel_extra (38), en la linea de abajo del foreach
foreach a in tend_todas_extra desc_trab14_extra tend_orden_extra tend_pe_vec_extra tend_lab_vec_extra desc_extra tend_pe_madres_extra tend_pe_nivel_extra ///
	tend_pe_madres_nivel_extra {
	capture confirm file "$est/`a'.dta"
	if _rc {
		display "FALTA: `a'"
		continue
	}
	append using "$est/`a'.dta", force
	replace archivo = "`a'" if missing(archivo)
}
* REVISAR: 9 archivos
tab archivo

*MINIMO DE 10 CASOS POR CELDA: si una celda resume a menos de 10 personas, sus valores quedan vacios
* REVISAR: anotar cuantas celdas se borran
count if n_mujeres < 10
count if n_ninos < 10
replace empleo_formal = . if n_mujeres < 10
replace ingreso_real = . if n_mujeres < 10
replace meses_todas = . if n_mujeres < 10
replace emp = . if n_mujeres < 10
replace ing = . if n_mujeres < 10
replace mes = . if n_mujeres < 10
* CAMBIO 5: nacimientos del 28 (nac)
replace nac = . if n_mujeres < 10
replace nac1 = . if n_mujeres < 10
replace nac2 = . if n_mujeres < 10
replace nac3 = . if n_mujeres < 10
replace n_nac = . if n_mujeres < 10
* CAMBIO 7: madres con hijo matriculado y con hijo de 0 a 4 (36)
replace madres_matric = . if n_mujeres < 10
replace n_h04 = . if n_mujeres < 10
* CAMBIO 11: madres con hijo matriculado y con hijo de cada edad, por nivel (38). ANTES de borrar n_mujeres
replace madres_sc = . if n_mujeres < 10
replace madres_jd = . if n_mujeres < 10
replace n_h02 = . if n_mujeres < 10
replace n_h34 = . if n_mujeres < 10
replace n_mujeres = . if n_mujeres < 10
replace matr = . if n_ninos < 10
replace n_ninos = . if n_ninos < 10
* nacimientos: si el numero de nacimientos es menor que 10, tambien se borra
replace nac = . if nac < 10
replace nac1 = . if nac1 < 10
replace nac2 = . if nac2 < 10
replace nac3 = . if nac3 < 10
replace n_nac = . if n_nac < 10
replace madres_matric = . if madres_matric < 10
replace n_h04 = . if n_h04 < 10
* CAMBIO 12: lo mismo para el 38
replace madres_sc = . if madres_sc < 10
replace madres_jd = . if madres_jd < 10
replace n_h02 = . if n_h02 < 10
replace n_h34 = . if n_h34 < 10

save "$est/desc_extra_todo.dta", replace
export delimited using "$est/desc_extra_todo.csv", replace

log close
