# Extracción de las estimaciones extra

Después de correr `34_juntar_extra.do`. Cambiar la fecha de la carpeta por la del día en que se pide.
**Verificar en el RIS** filas × columnas de cada csv antes de enviar.
Las dimensiones de abajo se **confirmaron el 22/11 corriendo todos los do-files con bases de prueba** (mismas variables que el RIS, datos inventados), y el 23/11 de nuevo con el 38.
**Si se omitió el EF mujer del 29:** coefs 612 filas, V 570 filas y 42 nombres (el 34 muestra `FALTA: V_indm_tr14_ingreso_real`, es esperado).

## Antes de pedir la extracción

- [ ] Ningún log termina con error (`r(...)`) y todos dicen "closed on" al final: `log_todas_extra`, `log_trab14_extra`, `log_orden_extra`, `log_vecinas_extra`, `log_robustez_extra`, `log_desc_extra`, `log_superficie_extra`, `log_pe_madres_extra`, `log_pe_nivel_extra`, `log_pe_madres_nivel_extra`, `log_juntar_extra`.
- [ ] El log del `34` no muestra ningún aviso "FALTA: ..." (la línea con el código `display "FALTA..."` sí aparece siempre: esa no cuenta).
- [ ] `coefs_extra.csv`: **627 filas × 9 columnas** (37 modelos × 15 + 6 modelos × 12).
- [ ] `V_extra.csv`: **584 filas × 16 columnas**, 43 nombres (37 × 14 filas + 6 × 11 filas).
- [ ] `coefs_cs_extra.csv`: **52 filas × 6 columnas** (4 outcomes × 13 términos: Tm5–Tm1, Tp0–Tp6, Post_avg). Si su versión de csdid agrega Pre_avg, son 56: anotar.
- [ ] `V_cs_extra.csv`: **mismas filas que `coefs_cs_extra`** × 15 columnas (o 16 con Pre_avg).
- [ ] `desc_extra_todo.csv`: **1.599 filas × 36 columnas** esperadas (si da distinto, anotar, no es error necesariamente).
- [ ] Ninguna celda con menos de 10 personas (lo hace el `34`; anotar cuántas borró).
- [ ] Ningún resultado pegado dentro de los do-files.

## Anotar a mano de los logs (no se extraen)

- `log_todas_extra`: `tab alguna_h5` (% de mujeres que nunca tienen hijo menor de 5); `tab n_anios_t1`; `list ... if k == -1` (N y UV).
- `log_trab14_extra`: `tab trab14`, `tab trab14_12 trab14`, `tab trab14 trat, col` (mujeres en cada grupo); `tab anio_ent` (todas 2014).
- `log_orden_extra`: `tab tuvo_hijo _merge`; `count if tuvo_hijo == 1 & missing(hijos_antes)` (0 o muy pocos); `tab suma tuvo_hijo`; `tab hijos_pre2014`; `tabstat ya_tuvo_2do`.
- `log_vecinas_extra`: `count` de UV tratadas (**319**; si da 447 la base de cobertura es la antigua: AVISAR); `tab g1_vec if anio == 2016`; los dos `tab _merge`.
- `log_robustez_extra`: los `tab rel_t1_bin` de A (12 valores, −5 a 6); de B, `tab g1 if anio == 2014` y el **`estat simple`** de cada outcome (efecto promedio de Callaway-Sant'Anna).
- `log_desc_extra`: `gduplicates report run_alu_inn anio`; `tab r1835 if tuvo_hijo == 1`.
- `log_superficie_extra`: `tab grande_sup trat, m` (local: 182 chicas y 137 grandes); `tabstat superficie_km2, by(grande_sup)`.
- `log_pe_madres_extra`: `tab anio tiene_h04, row` (% de madre-años con hijo de 0 a 4); `tab anio alguno_matric` en todas y solo con hijo 0–4; `list ... if k == -1` (N y UV iguales a empleo del `02`).
- `log_pe_nivel_extra`: `gduplicates report run_alu_inn anio`; `tab edad` (solo 0 a 4); `count if nivel == ""` (0); `tab nivel matriculado, row` (% matriculado en sala cuna y jardín); `list ... if k == -1`.
- `log_pe_madres_nivel_extra`: `tab edad` (solo 0 a 4); los 4 `tab anio ..., row` (% de madre-años con hijo de 0–2 / 3–4 y con hijo matriculado en cada nivel); los dos `count if matric_...` (0); `list ... if k == -1` (N y UV **iguales al 36**).

## Texto para el formulario

**Carpeta exacta:**
…\02_RESULTADOS\Extracción\AAAAMMDD

**Archivos exactos:**
```
coefs_extra.csv (627x9)
V_extra.csv (584x16)
coefs_cs_extra.csv (52x6)
V_cs_extra.csv (52x15)
desc_extra_todo.csv (VERIFICAR FILAS x COLUMNAS)
28_todas_mujeres_extra.do
29_trabajaban2014_extra.do
30_segundo_hijo_extra.do
31_vecinas_extra.do
32_robustez_uv_extra.do
33_desc_extra.do
34_juntar_extra.do
35_superficie_extra.do
36_pe_madres_extra.do
37_pe_nivel_extra.do
38_pe_madres_nivel_extra.do
```

**Contenido:**
1. `coefs_extra.csv`: coeficientes de estudios de eventos (coeficiente, error estándar, N, n° de unidades vecinales, media del grupo control) por año relativo a la apertura de jardines: empleo, ingresos y fertilidad de todas las mujeres y de mujeres sin hijos pequeños; madres según su situación laboral en 2014; nacimientos por orden; matrícula y empleo en unidades vecinales colindantes; cambios de unidad vecinal; resultados según superficie de la unidad vecinal; matrícula de los hijos de las madres de la muestra laboral, total y por nivel; y matrícula por nivel (sala cuna y jardín).
2. `V_extra.csv`: matrices de varianzas-covarianzas de los coeficientes anteriores (43 modelos; la columna "nombre" identifica el modelo).
3. `coefs_cs_extra.csv`: efectos por año relativo a la apertura con un estimador alternativo (Callaway y Sant'Anna), usando como control las unidades vecinales que aún no reciben jardín.
4. `V_cs_extra.csv`: matrices de varianzas-covarianzas de los coeficientes del punto 3.
5. `desc_extra_todo.csv`: tendencias por año y cohorte de apertura, nacimientos por grupo de edad y año, y población por unidad vecinal (percentiles) por grupo y año.

**Resguardos:** ningún archivo contiene datos individuales ni identificadores. Todo está agregado por unidad vecinal, año, grupo o cohorte. Las celdas que resumen a menos de 10 personas o nacimientos quedaron como valor faltante. Los códigos no contienen resultados.

**Justificación:**
Estimaciones agregadas complementarias a la extracción anterior (pruebas de mecanismo, efectos en unidades vecinales colindantes, heterogeneidad y robustez), necesarias para el análisis final del estudio. Las matrices de varianzas se necesitan para calcular efectos promedio y pruebas conjuntas fuera del servidor. No contienen información individual.

## De dónde salen las dimensiones

- **coefs (627 × 9):** `28` 204 (12 modelos × 15 + 2 × 12) · `29` 75 · `30` 60 · `31` 45 · `32` A 48 (4 × 12) · `35` 120 · `36` 15 · `37` 30 · `38` 30.
- **V (584 × 16):** 37 matrices de 14 × 14 = 518 + 6 de 11 × 11 (los `mov18_`) = 66. Columnas: nombre, d1–d4, d6–d15, fila (las de 11 × 11 tienen vacías d13–d15).
- **coefs_cs (52 × 6):** columnas modelo, outcome, termino, b, se, n_uv. La fila Tm1 (k = −1) tiene b = 0 y se vacío: es la referencia.
- **desc (1.599 filas):** 5 tendencias de 121 filas (11 años × 11 cohortes: `tend_orden`, `tend_pe_vec`, `tend_lab_vec`, `tend_pe_madres`, `tend_pe_madres_nivel`) = 605; `tend_todas` y `tend_pe_nivel` con 2 grupos = 242 cada una; `desc_trab14` 363 (3 grupos × 121); `desc_extra` 147 (121 + 22 + 4).
