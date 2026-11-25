*CORRE TODO - VERSION CORREGIDA - SESION 1 DE STATA (preparado 06/11/2026)
*Al mismo tiempo, en OTRA ventana de Stata, correr 00_correr_corregido_stata2.do
*Si uno se cae, los demas siguen: revisar cada log al terminar
*El orden importa: el 02 guarda uv_tamano.dta, que usan el 03, el 01 y el 25

clear all
* OJO: reemplazar RUTA_DOFILES por la carpeta donde quedaron estos do-files en el RIS
global dof "RUTA_DOFILES"

capture noisily do "$dof/02_laboral_corregido.do"
capture noisily do "$dof/03_primera_etapa_corregido.do"
capture noisily do "$dof/01_fertilidad_corregido.do"
capture noisily do "$dof/25_descriptivas_corregido.do"
capture noisily do "$dof/08a_ef_mujer_empleo_corregido.do"

*Cuando terminen ESTA sesion y la sesion 2, correr a mano:
*do "$dof/26_juntar_extraccion_corregido.do"
