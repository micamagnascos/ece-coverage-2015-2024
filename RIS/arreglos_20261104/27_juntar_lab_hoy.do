*JUNTAR SOLO EL 02 PARA EXTRAER HOY (10/11/2026)
*Correr en una ventana NUEVA de Stata (las otras dos siguen corriendo)
*Nombres con fecha, para no confundirlos con los _todos_corregido del 26

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_juntar_lab_20261110.txt", text replace

*1. COEFICIENTES (18 modelos x 15 filas = 270)
use "$est/coefs_lab_corregido.dta", clear
count
tab outcome modelo
export delimited using "$est/coefs_lab_20261110.csv", replace

*2. MATRICES V (18, de 14 x 14 = 252 filas)
clear
gen str40 nombre = ""
foreach v in lab_sa_w_empleo_formal lab_sa_w_ingreso_real lab_sa_w_ingreso_trab lab_sa_w_meses_todas lab_sa_w_meses_trab lab_sa_w_n_hijos_menor5 ///
	lab_sa_mov_tasa_llegada lab_sa_mov_ln_n_mujeres lab_sa_mov_tasa_salida ///
	lab_sa_w_grande_empleo_formal lab_sa_w_chica_empleo_formal lab_sa_w_grande_ingreso_real lab_sa_w_chica_ingreso_real ///
	lab_sa_w_bal_empleo_formal lab_sa_w_bal_ingreso_real lab_sa_w_bal_ingreso_trab lab_sa_w_bal_meses_todas lab_sa_w_bal_meses_trab {
	append using "$est/V_`v'.dta"
	replace nombre = "`v'" if missing(nombre)
}
gen orden = _n
bys nombre (orden): gen fila = _n
drop orden
*REVISAR: 18 nombres con 14 filas cada uno
tab nombre
export delimited using "$est/V_lab_20261110.csv", replace

*3. TENDENCIAS Y BALANCE
use "$est/tend_lab_corregido.dta", clear
gen str40 archivo = "tend_lab_corregido"
append using "$est/balance_lab_corregido.dta"
replace archivo = "balance_lab_corregido" if missing(archivo)
tab archivo
export delimited using "$est/desc_lab_20261110.csv", replace

log close
