*00 CORRER 05/12: 24 y despues base sin corte de edad -> primera etapa
*Respaldo hecho a mano antes de correr esto (copias _18a70): muestra_laboral_ingresos_v60_entrada.parquet,
*  muestra_fertilidad_v60.parquet y primera_etapa_panel_uv_v60.dta. Lo demas se rehace volviendo a poner los 4 keep del panel
*OJO: desde aqui, todo do-file que lea las bases usa la base NUEVA (sin corte de edad). Para comparar con la tesis, usar las _18a70
*Usar el mismo 09 y 11 de la tesis
capture noisily do "RUTA/24_ef_mujer_uv2022.do"
capture noisily do "RUTA/rsh_uv_panel_2014_2024.do"
capture noisily do "RUTA/limpieza_hijos_2014_2024.do"
capture noisily do "RUTA/09_merge_muestra_v60.do"
capture noisily do "RUTA/11_primera_etapa_v60.do"
capture noisily do "RUTA/03_primera_etapa_sinedad.do"
