*JUNTAR TODO PARA LA EXTRACCION - VERSION CORREGIDA
* NUEVO (preparado 06/11/2026). Corre AL FINAL, cuando terminaron 02, 03, 01, 25, 08a y 08b
* Junta en 3 archivos (dta y csv) todo lo que hay que extraer:
*   coefs_todos_corregido : todos los coeficientes (columna "archivo" = de que do-file viene)
*   V_todos_corregido     : todas las matrices V (columna "nombre" = que modelo; "fila" = fila de la matriz)
*   desc_todos_corregido  : todas las descriptivas, tendencias y balance (columna "archivo")
* Si falta algun archivo, el log dice "FALTA: ..." y sigue con los demas. REVISAR el log antes de extraer

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_juntar_corregido.txt", text replace


*1. COEFICIENTES
clear
gen str40 archivo = ""
foreach a in coefs_pe_corregido coefs_lab_corregido coefs_fert_corregido coefs_indm_lab_corregido coefs_indm_fert_corregido {
	capture confirm file "$est/`a'.dta"
	if _rc {
		display "FALTA: `a'"
		continue
	}
	append using "$est/`a'.dta"
	replace archivo = "`a'" if missing(archivo)
}
* REVISAR: deben aparecer los 5 archivos
tab archivo
tab modelo archivo
save "$est/coefs_todos_corregido.dta", replace
export delimited using "$est/coefs_todos_corregido.csv", replace


*2. MATRICES V (65)
clear
gen str40 nombre = ""
foreach v in pe_sa_w_tasa_matricula pe_sa_w_grande_tasa_matricula pe_sa_w_chica_tasa_matricula pe_sa_w_bal_tasa_matricula ///
	lab_sa_w_empleo_formal lab_sa_w_ingreso_real lab_sa_w_ingreso_trab lab_sa_w_meses_todas lab_sa_w_meses_trab lab_sa_w_n_hijos_menor5 ///
	lab_sa_mov_tasa_llegada lab_sa_mov_ln_n_mujeres lab_sa_mov_tasa_salida ///
	lab_sa_w_grande_empleo_formal lab_sa_w_chica_empleo_formal lab_sa_w_grande_ingreso_real lab_sa_w_chica_ingreso_real ///
	lab_sa_w_bal_empleo_formal lab_sa_w_bal_ingreso_real lab_sa_w_bal_ingreso_trab lab_sa_w_bal_meses_todas lab_sa_w_bal_meses_trab ///
	fert_sa_w_tuvo_hijo fert_sa_w_nac_acum fert_sa_w_hijos_total fert_sa_w_hijos_pre2014 fert_sa_w_es_madre ///
	fert_sa_mov_tasa_llegada fert_sa_mov_ln_n_mujeres fert_sa_mov_tasa_salida ///
	fert_sa_w_grande_tuvo_hijo fert_sa_w_chica_tuvo_hijo ///
	fert_sa_w_bal_tuvo_hijo fert_sa_w_bal_nac_acum fert_sa_w_bal_hijos_total fert_sa_w_bal_hijos_pre2014 fert_sa_w_bal_es_madre ///
	fert_sa_w_h0_tuvo_hijo fert_sa_w_h1_tuvo_hijo fert_sa_w_h2_tuvo_hijo fert_sa_w_h0_nac_acum fert_sa_w_h1_nac_acum fert_sa_w_h2_nac_acum ///
	indm_lab_empleo_formal indm_lab_ingreso_real indm_lab_ingreso_trab indm_lab_meses_todas indm_lab_meses_trab ///
	indm_lab_bal_empleo_formal indm_lab_bal_ingreso_real indm_lab_bal_ingreso_trab indm_lab_bal_meses_todas indm_lab_bal_meses_trab ///
	indm_fert_tuvo_hijo indm_fert_nac_acum indm_fert_es_madre indm_fert_bal_tuvo_hijo indm_fert_bal_nac_acum indm_fert_bal_es_madre ///
	indm_fert_h0_tuvo_hijo indm_fert_h1_tuvo_hijo indm_fert_h2_tuvo_hijo indm_fert_h0_nac_acum indm_fert_h1_nac_acum indm_fert_h2_nac_acum {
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
* REVISAR: deben ser 65 nombres, casi todos con 14 filas (la balanceada de primera etapa tiene 6)
tab nombre
save "$est/V_todos_corregido.dta", replace
export delimited using "$est/V_todos_corregido.csv", replace


*3. DESCRIPTIVAS, TENDENCIAS Y BALANCE
clear
gen str40 archivo = ""
foreach a in desc_lab_corregido desc_fert_corregido desc_pe_corregido desc_indm_lab_corregido desc_indm_fert_corregido tend_lab_corregido tend_pe_corregido tend_fert_corregido balance_lab_corregido {
	capture confirm file "$est/`a'.dta"
	if _rc {
		display "FALTA: `a'"
		continue
	}
	append using "$est/`a'.dta", force
	replace archivo = "`a'" if missing(archivo)
}
* REVISAR: deben aparecer los 9 archivos
tab archivo
save "$est/desc_todos_corregido.dta", replace
export delimited using "$est/desc_todos_corregido.csv", replace


log close
