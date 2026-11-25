# Extracción de la versión corregida

Después de correr `26_juntar_extraccion_corregido.do`. Cambiar la fecha de la carpeta por la del día en que se pide.
Las dimensiones son las esperadas; **verificarlas en el RIS** antes de enviar (abrir cada csv y mirar filas × columnas).
Al llegar: `python RIS/revisar_extraccion.py RIS/AAAAMMDD` (hay que adaptarlo a los archivos juntados; lo hago yo).

## Antes de pedir la extracción

- [ ] El log de `26` no dice "FALTA" en ningún archivo.
- [ ] `tab archivo` en coeficientes: 5 archivos. En descriptivas: 9 archivos.
- [ ] `tab nombre` en V: 65 nombres.
- [ ] Ningún resultado pegado dentro de los do-files.

## Anotar a mano de los logs (no se extraen)

- `log_lab_corregido.txt`: `tab grande trat` y `tab terc trat` (cuántas tratadas en cada grupo de tamaño); `tabstat pob_base, by(grande)`.
- `log_pe_corregido.txt` y `log_fert_corregido.txt`: `tab _merge` del tamaño (casi todo debe ser 3).
- `log_desc_corregido.txt`: `gduplicates report run_alu_inn anio`.
- `log_indm_lab_corregido.txt` y `log_indm_fert_corregido.txt`: `gunique uv_fija` (debe ser cerca de 4.400).

## Nivel de ingreso de las tratadas en 2014 (para leer los efectos en %) — agregado 13/11

Ya viene dentro de `desc_todos_corregido.csv`. **Comprobar en el RIS antes de pedir** que las filas existen y anotar los números por si acaso:

```stata
use "$est/desc_lab_corregido.dta", clear
list tabla trat n ingreso_real ingreso_trab p50_ing_trab meses_todas meses_trab if anio == 2014 & inlist(tabla, "por_anio", "por_anio_bal")
use "$est/desc_indm_lab_corregido.dta", clear
list g1_f bal n_mujeres ingreso_real ingreso_trab meses_todas meses_trab if anio == 2014 & tabla == "cohorte_anio"
```

- [ ] Muestra laboral, `trat = 1`, 2014: `ingreso_real`, `ingreso_trab` (denominadores de `sa_w`)
- [ ] Muestra laboral balanceada, `trat = 1`, 2014 (denominadores de `sa_w_bal`)
- [ ] EF de mujer: filas 2014 con `g1_f > 0` (denominador de `sa_indm`; promedio ponderado por `n_mujeres`, se calcula local)
- [ ] Lo mismo para `trat = 0` (para comparar con `media_ctr`)

Localmente, el script de resultados muestra cada efecto de ingreso en: pesos mensuales de 2024, pesos anuales, % de las tratadas en 2014, % de `media_ctr`, y la descomposición empleo × ingreso de las que trabajan.

## Tipear a mano y anotar: % de nacimientos de mujeres de 18–35 en 2014 (para la sección de datos)

Qué parte de los nacimientos 2014–2024 de mujeres v60 (18–49 cada año) corresponde a mujeres de 18 a 35 en 2014. Anotar el % total y el % de 2014 y 2024.

```
pq use rut_inn anio per_edad tuvo_hijo using "$muestra/muestra_fertilidad_v60.parquet", clear
bys rut_inn (anio): gen edad14 = per_edad[1] - (anio[1] - 2014)
gen r1835 = inrange(edad14, 18, 35)
tab r1835 if tuvo_hijo == 1
tab anio r1835 if tuvo_hijo == 1, row nofreq
```

## Tipear a mano y anotar: población RSH por UV (para la sección de datos)

Personas en la RSH por UV (`pob_total_uv`), tratadas vs nunca tratadas, en 2014 y 2024. Anotar p25, p50, p75, promedio y N de cada tabla.

```
pq use id_uv_2024 anio g1 pob_total_uv using "$muestra/muestra_laboral_ingresos_v60_entrada.parquet", clear
gcollapse (firstnm) g1 pob_total_uv, by(id_uv_2024 anio)
gen trat = (g1 > 0 & !missing(g1))
tabstat pob_total_uv if anio == 2014, by(trat) stat(p25 p50 p75 mean n)
tabstat pob_total_uv if anio == 2024, by(trat) stat(p25 p50 p75 mean n)
```

## Texto para el formulario

**Nombre del estudio:**
El impacto de los jardines infantiles en la fertilidad, participación laboral femenina, y desarrollo infantil en Chile

**Carpeta exacta:**
…\02_RESULTADOS\Extracción\AAAAMMDD

**Archivos exactos:**
```
coefs_todos_corregido.csv (967x9)
V_todos_corregido.csv (902x16)
desc_todos_corregido.csv (VERIFICAR FILAS x COLUMNAS)
02_laboral_corregido.do
03_primera_etapa_corregido.do
01_fertilidad_corregido.do
25_descriptivas_corregido.do
08a_ef_mujer_empleo_corregido.do
08b_ef_mujer_fert_corregido.do
26_juntar_extraccion_corregido.do
```

**Justificación:**
Estimaciones agregadas (coeficientes, errores estándar y matrices de varianza de estudios de evento a nivel de unidad vecinal y año) y estadísticas descriptivas agregadas por año, cohorte y grupo, necesarias para el análisis final del estudio. No contienen información individual.

## De dónde salen las dimensiones esperadas

- **coefs_todos (967 × 9):** 64 modelos × 15 filas (una fila k = −1 con N, más 14 k) + la primera etapa balanceada con 7 filas. Columnas: archivo, modelo, outcome, k, b, se, N, n_uv, media_ctr.
- **V_todos (902 × 16):** 64 matrices de 14 × 14 + la primera etapa balanceada de 6 × 6. Columnas: nombre, d1–d4, d6–d15, fila. Si alguna submuestra no tiene algún k, esa matriz es más chica: está bien, pero hay que anotarlo.
- **desc_todos:** depende de los datos; anotar filas y columnas en el RIS.
