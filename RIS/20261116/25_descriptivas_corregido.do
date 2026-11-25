*DESCRIPTIVAS DE TODAS LAS MUESTRAS - VERSION CORREGIDA
* NUEVO (preparado 06/11/2026). Corre DESPUES del 02 (usa uv_tamano.dta)
* Guarda una sola base por muestra, con una columna "tabla" que dice que tabla es cada fila:
*   desc_lab_corregido.dta  (madres, muestra laboral)
*   desc_fert_corregido.dta (mujeres 18-35 en 2014)
*   desc_pe_corregido.dta   (niños de primera etapa)
* Las descriptivas de las muestras con efecto fijo de mujer se guardan dentro del 08a y el 08b
* trat = 1 si la UV donde vive ese año recibe jardin en algun momento (g1 > 0)
* En las tablas por cohorte y año: k = anio - g1 (g1 = 0 son las control)

clear all
do "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\estimaciones/00_setup.do"
capture log close
log using "$est/log_desc_corregido.txt", text replace


************************************************************************
* 1. MUESTRA LABORAL (madres v60, entrada desde el primer año)
************************************************************************

pq use rut_inn anio id_uv_2024 g1 muestra_t1 per_edad per_fic_tipoeducacion_id n_hijos_menor5 renta_imponible_anual monto_dep_anual monto_indep_anual meses_con_renta meses_cotizados_total mueve24 cambia_uv24 using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear
keep if muestra_t1 == 1

*ingresos y meses: igual que en el 02
egen monto_cot = rowtotal(monto_dep_anual monto_indep_anual), missing
gen ingreso_anual = renta_imponible_anual
replace ingreso_anual = monto_cot if missing(renta_imponible_anual)
replace ingreso_anual = renta_imponible_anual + monto_indep_anual if !missing(monto_indep_anual) & !missing(renta_imponible_anual)
gen empleo_formal = (ingreso_anual > 0 & !missing(ingreso_anual))
gen ingreso_total = ingreso_anual
replace ingreso_total = 0 if missing(ingreso_total)

gen factor_ipc = .
replace factor_ipc = 1.5644 if anio == 2014
replace factor_ipc = 1.4985 if anio == 2015
replace factor_ipc = 1.4381 if anio == 2016
replace factor_ipc = 1.4141 if anio == 2017
replace factor_ipc = 1.3796 if anio == 2018
replace factor_ipc = 1.3433 if anio == 2019
replace factor_ipc = 1.3093 if anio == 2020
replace factor_ipc = 1.2613 if anio == 2021
replace factor_ipc = 1.1212 if anio == 2022
replace factor_ipc = 1.0420 if anio == 2023
replace factor_ipc = 1      if anio == 2024

gen ingreso_real = ingreso_total * factor_ipc / 12
gen ingreso_trab = ingreso_real if empleo_formal == 1

egen meses_todas = rowmax(meses_con_renta meses_cotizados_total)
replace meses_todas = 0 if missing(meses_todas)
replace meses_todas = 12 if meses_todas > 12 & !missing(meses_todas)
gen meses_trab = meses_todas if empleo_formal == 1

drop renta_imponible_anual monto_dep_anual monto_indep_anual monto_cot ingreso_anual ingreso_total meses_con_renta meses_cotizados_total factor_ipc

gen trat = (g1 > 0 & !missing(g1))
gen uno = 1
gen hijo5 = (n_hijos_menor5 > 0 & !missing(n_hijos_menor5))
bys rut_inn: gen n_anios = _N
gen bal = (n_anios == 11)
bys rut_inn (anio): gen entra = (_n == 1)


*hijos menores de 5 por madre, agrupado (3 = 3 o mas)
gen hijos5_cat = min(n_hijos_menor5, 3)
tab hijos5_cat


*tabla 1: por año, tratadas y control (todas)
preserve
gcollapse (sum) n = uno n_hijo5 = hijo5 n_bal = bal (mean) per_edad n_hijos_menor5 empleo_formal ingreso_real ingreso_trab meses_todas meses_trab mueve24 (p50) p50_edad = per_edad p50_ing_trab = ingreso_trab p50_meses_trab = meses_trab, by(anio trat)
gen str20 tabla = "por_anio"
tempfile l1
save `l1'
restore

*tabla 2: por año, solo balanceadas
preserve
keep if bal == 1
gcollapse (sum) n = uno n_hijo5 = hijo5 (mean) per_edad n_hijos_menor5 empleo_formal ingreso_real ingreso_trab meses_todas meses_trab mueve24 (p50) p50_edad = per_edad p50_ing_trab = ingreso_trab p50_meses_trab = meses_trab, by(anio trat)
gen str20 tabla = "por_anio_bal"
tempfile l2
save `l2'
restore

*tabla 3: por cohorte y año (k = anio - g1): mujeres, con hijo menor de 5, balanceadas, que entran ese año
preserve
gcollapse (sum) n = uno n_hijo5 = hijo5 n_bal = bal n_entran = entra, by(g1 anio)
gen str20 tabla = "cohorte_anio"
tempfile l3
save `l3'
restore

*tabla 4: años observados por mujer, segun año de entrada (anio = año de entrada)
preserve
keep if entra == 1
gcollapse (sum) n = uno, by(n_anios anio trat)
gen str20 tabla = "n_anios_entrada"
tempfile l4
save `l4'
restore

*tabla 5: educacion por año
preserve
gcollapse (sum) n = uno, by(anio per_fic_tipoeducacion_id trat)
gen str20 tabla = "educacion"
tempfile l5
save `l5'
restore

*tabla 6: numero de hijos menores de 5 por madre, por año (3 = 3 o mas)
preserve
gcollapse (sum) n = uno, by(anio hijos5_cat trat)
gen str20 tabla = "n_hijos_menor5"
tempfile l6
save `l6'
restore

*tabla 7: se muda alguna vez (2017-2024)
preserve
keep if entra == 1
gcollapse (mean) cambia_uv24 (sum) n = uno, by(trat bal)
gen str20 tabla = "mudanza_alguna"
tempfile l7
save `l7'
restore

*tabla 8: UV por año, tratadas y control, por tamaño: numero de UV y madres por UV
preserve
gcollapse (sum) n_madres = uno, by(id_uv_2024 anio trat)
merge m:1 id_uv_2024 using "$muestra/uv_tamano.dta", keep(master match) nogen
gcollapse (count) n_uv = n_madres (mean) madres_por_uv = n_madres pob_base (p50) p50_madres = n_madres p50_pob = pob_base, by(anio trat grande)
gen str20 tabla = "uv"
tempfile l8
save `l8'
restore

*tabla 9: madres con hijo menor de 5 POR UV, promedio entre UV, por cohorte y año (k = anio - g1)
preserve 
gcollapse (sum) n_madres = uno n_hijo5 = hijo5, by(id_uv_2024 anio g1)
gen prop_hijo5 = n_hijo5 / n_madres
gcollapse (count) n_uv = n_madres (mean) madres_por_uv = n_madres hijo5_por_uv = n_hijo5 prop_hijo5, by(g1 anio)
gen str20 tabla = "uv_hijo5"
tempfile l9
save `l9'
restore 

use `l1', clear
append using `l2'
append using `l3'
append using `l4'
append using `l5'
append using `l6'
append using `l7'
append using `l8'
append using `l9'
save "$est/desc_lab_corregido.dta", replace



************************************************************************
* 2. MUESTRA FERTILIDAD (mujeres v60 de 18 a 35 en 2014)
************************************************************************

pq use rut_inn anio id_uv_2024 g1 muestra_t1 per_edad tuvo_hijo nac_acum hijos_total hijos_pre2014 mueve24 cambia_uv24 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\bases_muestra/muestra_fertilidad_v60.parquet", clear
duplicates drop rut_inn anio, force
bys rut_inn (anio): gen edad14 = per_edad[1] - (anio[1]- 2014)
keep if inrange(edad14, 18, 35)
keep if muestra_t1 == 1

gen es_madre = (hijos_total > 0) if !missing(hijos_total)
gen trat = (g1 > 0 & !missing(g1))
gen uno = 1
bys rut_inn: gen n_anios = _N
gen bal = (n_anios == 11)
bys rut_inn (anio): gen entra = (_n == 1)

*tabla 1: por año (todas)
preserve
gcollapse (sum) n = uno n_nac = tuvo_hijo n_bal = bal (mean) tuvo_hijo es_madre nac_acum hijos_total hijos_pre2014 per_edad edad14 mueve24, by(anio trat)
gen str20 tabla = "por_anio"
tempfile f1
save `f1'
restore

*tabla 2: por año, solo balanceadas
preserve
keep if bal == 1
gcollapse (sum) n = uno n_nac = tuvo_hijo (mean) tuvo_hijo es_madre nac_acum hijos_total hijos_pre2014 per_edad edad14 mueve24, by(anio trat)
gen str20 tabla = "por_anio_bal"
tempfile f2
save `f2'
restore

*tabla 3: por cohorte y año
preserve
gcollapse (sum) n = uno n_nac = tuvo_hijo n_bal = bal n_entran = entra, by(g1 anio)
gen str20 tabla = "cohorte_anio"
tempfile f3
save `f3'
restore

*tabla 4: nacimientos por edad y año
preserve
gcollapse (sum) n = uno n_nac = tuvo_hijo, by(anio per_edad trat)
gen str20 tabla = "nac_por_edad"
tempfile f4
save `f4'
restore

*tabla 5: años observados por mujer, segun año de entrada
preserve
keep if entra == 1
gcollapse (sum) n = uno, by(n_anios anio trat)
gen str20 tabla = "n_anios_entrada"
tempfile f5
save `f5'
restore

*tabla 6: se muda alguna vez
preserve
keep if entra == 1
gcollapse (mean) cambia_uv24 (sum) n = uno, by(trat bal)
gen str20 tabla = "mudanza_alguna"
tempfile f6
save `f6'
restore

use `f1', clear
append using `f2'
append using `f3'
append using `f4'
append using `f5'
append using `f6'
save "$est/desc_fert_corregido.dta", replace



************************************************************************
* 3. NIÑOS DE PRIMERA ETAPA (hijos de 0 a 4 de madres v60)
************************************************************************

use run_alu_inn anio anio_nac_hijo matriculado id_uv_2024 g1 muestra_t1 using "\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\01_DATOS_SALIDA\FERTILIDAD_ML\primera etapa/primera_etapa_panel_v60.dta", clear
keep if muestra_t1 == 1
* REVISAR Y ANOTAR: si hay duplicados niño-año (un niño con dos matriculas el mismo año)
gduplicates report run_alu_inn anio

gen edad = anio - anio_nac_hijo
gen trat = (g1 > 0 & !missing(g1))
gen uno = 1

*tabla 1: niños y matricula por año y edad
preserve
gcollapse (sum) n = uno n_mat = matriculado (mean) tasa_mat = matriculado, by(anio edad trat)
gen str20 tabla = "por_anio_edad"
tempfile p1
save `p1'
restore

*tabla 2: por cohorte y año
preserve
gcollapse (sum) n = uno n_mat = matriculado, by(g1 anio)
gen str20 tabla = "cohorte_anio"
tempfile p2
save `p2'
restore

*tabla 3: niños por UV
preserve
gcollapse (sum) n_ninos = uno, by(id_uv_2024 anio trat)
gcollapse (count) n_uv = n_ninos (mean) ninos_por_uv = n_ninos (p50) p50_ninos = n_ninos, by(anio trat)
gen str20 tabla = "uv"
tempfile p3
save `p3'
restore

use `p1', clear
append using `p2'
append using `p3'
save "$est/desc_pe_corregido.dta", replace


log close
