*CORRE ESTIMACIONES EXTRA - SESION 2 DE STATA (preparado 21/11/2026)
*Se corre al mismo tiempo que 00_correr_extra_stata1.do, en otra ventana de Stata
* CAMBIO 1: el 29 ahora tiene 4 estimaciones a nivel UV (rapidas) y 1 con efecto fijo de mujer (lenta). No depende de los otros do-files

clear all
* OJO: reemplazar RUTA_DOFILES por la carpeta donde quedaron estos do-files en el RIS
global dof "RUTA_DOFILES"

capture noisily do "$dof/29_trabajaban2014_extra.do"

*Cuando terminen ESTA sesion y la sesion 1, correr a mano:
*do "$dof/34_juntar_extra.do"
