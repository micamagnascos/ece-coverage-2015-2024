*CORRE TODO - VERSION CORREGIDA - SESION 2 DE STATA (preparado 06/11/2026)
*Se corre al mismo tiempo que 00_correr_corregido_stata1.do, en otra ventana de Stata
*El 08b no depende de los otros do-files

clear all
* OJO: reemplazar RUTA_DOFILES por la carpeta donde quedaron estos do-files en el RIS
global dof "RUTA_DOFILES"

capture noisily do "$dof/08b_ef_mujer_fert_corregido.do"

*Cuando terminen ESTA sesion y la sesion 1, correr a mano:
*do "$dof/26_juntar_extraccion_corregido.do"
