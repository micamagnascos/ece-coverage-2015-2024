*33 DESCRIPTIVAS QUE FALTARON EN LA EXTRACCION DEL 16/11
* NUEVO (preparado 21/11/2026). Todo queda en UNA base (desc_extra.dta, columna "tabla"), asi no hay que anotar a mano
*   tabla "tend_meses": tendencias por año y cohorte con meses trabajados (faltaban en tend_lab)
*   tabla "nac_1835"  : nacimientos de mujeres v60 (18-49 cada año) segun si tenian 18-35 en 2014
*   tabla "pob_uv"    : poblacion RSH por UV, tratadas vs control, 2014 y 2024 (p25, p50, p75, promedio, N)
* El gduplicates de niños queda en el log: ANOTAR

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_desc_extra.txt", text replace


*1. TENDENCIAS CON MESES (base UV-año del 02 corregido)
use "$muestra/lab_corregido_uv.dta", clear
gen emp = empleo_formal * n_mujeres
gen ing = ingreso_real * n_mujeres
gen mes = meses_todas * n_mujeres
gcollapse (sum) emp ing mes n_mujeres (count) n_uv = n_mujeres, by(anio g1)
gen str20 tabla = "tend_meses"
tempfile t1
save `t1'


*2. NACIMIENTOS DE MUJERES DE 18-35 EN 2014 (sobre todas las de 18-49 cada año)
pq use rut_inn anio per_edad tuvo_hijo muestra_t1 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\bases_muestra/muestra_fertilidad_v60.parquet", clear
duplicates drop rut_inn anio, force
bys rut_inn (anio): gen edad14 = per_edad[1] - (anio[1] - 2014)
gen r1835 = inrange(edad14, 18, 35)
keep if muestra_t1 == 1
* ANOTAR: % de los nacimientos que son de mujeres de 18-35 en 2014 (total y por año)
tab r1835 if tuvo_hijo == 1
tab anio r1835 if tuvo_hijo == 1, row nofreq
gen uno = 1
gcollapse (sum) n_nac = tuvo_hijo n_mujeres = uno, by(anio r1835)
gen str20 tabla = "nac_1835"
tempfile t2
save `t2'


*3. POBLACION RSH POR UV, 2014 Y 2024
* CAMBIO 1: se agrega muestra_t1 y se filtra (igual que el 25). Sin esto, las UV con jardin en 2014 quedaban como control
pq use id_uv_2024 anio g1 muestra_t1 pob_total_uv using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear
keep if muestra_t1 == 1
keep if inlist(anio, 2014, 2024)
gcollapse (firstnm) g1 pob_total_uv, by(id_uv_2024 anio)
gen trat = (g1 > 0 & !missing(g1))
gcollapse (p25) p25 = pob_total_uv (p50) p50 = pob_total_uv (p75) p75 = pob_total_uv (mean) media = pob_total_uv (count) n_uv = pob_total_uv, by(anio trat)
list
gen str20 tabla = "pob_uv"
tempfile t3
save `t3'


*4. DUPLICADOS DE NIÑOS (solo log)
use run_alu_inn anio using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_v60.dta", clear
* ANOTAR: niños con dos registros el mismo año
gduplicates report run_alu_inn anio


*JUNTAR
use `t1', clear
append using `t2'
append using `t3'
tab tabla
save "$est/desc_extra.dta", replace

log close
