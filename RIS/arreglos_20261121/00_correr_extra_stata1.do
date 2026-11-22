*CORRE ESTIMACIONES EXTRA - SESION 1 DE STATA (preparado 21/11/2026)
*Al mismo tiempo, en OTRA ventana de Stata, correr 00_correr_extra_stata2.do
*Si uno se cae, los demas siguen: revisar cada log al terminar
*Necesita las bases que guardaron el 02, el 03 y el 01 corregidos (16/11): lab_corregido_uv, fert_corregido_uv, salidas_*
*Necesita pares_vecinas_uv.dta (para el 31) y uv_superficie.dta (para el 35) en la carpeta cobertura

clear all
* OJO: reemplazar RUTA_DOFILES por la carpeta donde quedaron estos do-files en el RIS
global dof "RUTA_DOFILES"

*rapidos primero (bases UV-año ya guardadas)
capture noisily do "$dof/32_robustez_uv_extra.do"
capture noisily do "$dof/31_vecinas_extra.do"
* CAMBIO 1: se agregan el 35 (superficie), el 36 (primera etapa en madres) y el 37 (primera etapa por nivel)
capture noisily do "$dof/35_superficie_extra.do"
capture noisily do "$dof/36_pe_madres_extra.do"
capture noisily do "$dof/37_pe_nivel_extra.do"
capture noisily do "$dof/33_desc_extra.do"
capture noisily do "$dof/30_segundo_hijo_extra.do"
*lento (merges con rentas y cotizaciones)
capture noisily do "$dof/28_todas_mujeres_extra.do"

*Cuando terminen ESTA sesion y la sesion 2, correr a mano:
*do "$dof/34_juntar_extra.do"
