# Extracción 16/11/2026: resultados finales para la tesis

Extracción de los `*_corregido.do` (última sesión RIS antes de la tesis; plan en `RIS/arreglos_20261104/plan_tesis_final.md`).
Corrieron el 10/11 y el 13/11; `26` juntó todo en tres archivos. Este documento se irá completando bloque por bloque.

---

## 1. Revisión general: ¿llegó todo lo pedido?

**Sí. Llegó todo y no falta ningún modelo, matriz ni tabla.** Hay un solo artefacto, que se corrige localmente (1.3).

### 1.1 Archivos

| Archivo | Esperado | Llegó | Estado |
|---|---|---|---|
| `coefs_todos_corregido.csv` | 967 × 9 | 968 × 9 | 1 fila de más, es un artefacto (ver 1.3) |
| `V_todos_corregido.csv` | 902 × 16 | 902 × 16 | OK |
| `desc_todos_corregido.csv` | (anotar en el RIS) | 3.027 × 60 | OK, están los 9 archivos |
| 7 do-files (`01`, `02`, `03`, `08a`, `08b`, `25`, `26`) | 7 | 7 | OK |
| `anotaciones.txt` (pegado de logs) | — | sí | ver 1.5 |

### 1.2 Modelos (coeficientes + V)

64 modelos con 15 filas cada uno (k = −5 a 9, con k = −1 = 0 como referencia) y la primera etapa balanceada con k = −2 a 4. **Las 65 V calzan con los errores estándar**: la raíz de la diagonal de cada V coincide con la columna `se` (en ingreso las diferencias son de centésimas de peso, por redondeo).

| Bloque | Modelos | Resultados |
|---|---|---|
| Primera etapa (`pe`) | `sa_w`, `sa_w_bal`, `sa_w_grande`, `sa_w_chica` | `tasa_matricula` |
| Laboral UV (`lab`) | `sa_w`, `sa_w_bal` | `empleo_formal`, `ingreso_real` (con ceros), `ingreso_trab` (las que trabajan), `meses_todas`, `meses_trab` (+ `n_hijos_menor5` en `sa_w`) |
| | `sa_w_grande`, `sa_w_chica` | `empleo_formal`, `ingreso_real` |
| | `sa_mov` | `tasa_salida`, `tasa_llegada`, `ln_n_mujeres` |
| Fertilidad UV (`fert`, 18–35 en 2014) | `sa_w`, `sa_w_bal` | `tuvo_hijo`, `nac_acum`, `es_madre`, `hijos_total`, `hijos_pre2014` |
| | `sa_w_h0/h1/h2` | `tuvo_hijo`, `nac_acum` |
| | `sa_w_grande`, `sa_w_chica` | `tuvo_hijo` |
| | `sa_mov` | `tasa_salida`, `tasa_llegada`, `ln_n_mujeres` |
| EF de mujer laboral (`indm_lab`) | `sa_indm`, `sa_indm_bal` | los mismos 5 laborales |
| EF de mujer fertilidad (`indm_fert`) | `sa_indm`, `sa_indm_bal` | `tuvo_hijo`, `nac_acum`, `es_madre` |
| | `sa_indm_h0/h1/h2` | `tuvo_hijo`, `nac_acum` |

Tamaños (N = UV-año en los modelos UV; mujer-año en EF de mujer):

| Muestra | N | UV |
|---|---|---|
| Primera etapa `sa_w` / `bal` | 45.788 / 43.939 | 4.422 / 4.325 |
| Laboral `sa_w` / `bal` | 46.427 / 45.425 | 4.448 / 4.326 |
| Fertilidad `sa_w` / `bal` | 46.590 / 45.702 | 4.460 / 4.341 |
| EF mujer laboral / `bal` | 5.609.254 / 3.927.693 | 4.275 / 4.097 |
| EF mujer fertilidad / `bal` | 6.947.019 / 4.744.795 | 4.297 / 4.116 |

`gunique uv_fija` = 4.289 (lab) y 4.316 (fert): cerca de 4.400, como pedía el chequeo. **El problema de `float` (1.600 UV) quedó resuelto.**

### 1.3 Artefacto: fila k = −5 en la primera etapa balanceada

`coefs_pe_corregido / sa_w_bal` trae una fila k = −5 con **exactamente los mismos b y se que k = 4** (0,0314; 0,0054). No es una estimación:

- Ese modelo usa solo `d4 d6-d10` (k = −2 a 4); no existe `d1`.
- El programa `guardar` recorre k = −5 a 9 y busca la columna con `colnumb(T, "d1")`. Como `d1` no existe, Stata la tomó como abreviación de `d10` (k = 4).
- La V de ese modelo (6 × 6) no tiene k = −5, lo que lo confirma.

**Se borra localmente** y quedan las 967 filas esperadas. Los demás modelos no tienen este problema porque todos incluyen `d1`.

### 1.4 Detalles que no son errores, pero que hay que tener presentes

1. **`media_ctr` de la primera etapa balanceada = la de la completa (0,340).** Es correcto: el balanceo solo recorta a las tratadas; las nunca tratadas son las mismas.
2. **`sa_mov`, k = 9, sin error estándar (`tasa_salida` y `tasa_llegada`, en lab y fert).** La tasa necesita t−1, así que 2014 no existe. k = 9 solo lo aporta la cohorte 2015, cuyo k = −1 (2014) falta, y Sun-Abraham omite ese coeficiente (b = 0, se vacío; en la V la fila y columna de k = 9 son 0). Se grafica hasta k = 8. Es robustez, no un resultado principal.
3. **UV más pobladas: 235 tratadas; menos pobladas: 84 tratadas** (mediana de población RSH 2014 = 613,5). La heterogeneidad de las menos pobladas descansa en pocas UV tratadas, por eso sus intervalos son anchos. Con terciles serían 36 / 105 / 178: por eso se usó la mediana.
4. **El N de las más pobladas es idéntico en las tres muestras (24.003 UV-año, 2.230 UV).** Es esperable: las UV más pobladas aparecen todos los años en las tres bases. Lo que cambia entre muestras son las menos pobladas.
5. **Ingreso en pesos de 2024 sube mucho entre años** (`ingreso_trab` promedio: 461 mil en 2014 → 768 mil en 2024). El comentario del do-file esperaba poco movimiento, pero hay crecimiento real de salarios y, sobre todo, la muestra envejece (las mismas madres, con más experiencia). Los EF de año lo absorben; para la sección de datos conviene decirlo así. El deflactor está bien aplicado: la mediana de 2014 (344 mil en pesos de 2024) es coherente con el mínimo de ese año llevado a 2024 (~330 mil).
6. **`meses_todas` vs `empleo_formal` calza perfecto:** 0 meses ⇔ no empleada; 1–12 meses ⇔ empleada.
7. **EF de mujer, ingreso, k = 8 y 9:** caen a −11 mil / −29 mil (`ingreso_real`) y −15 mil / −35 mil (`ingreso_trab`), con errores estándar grandes. Solo aportan las cohortes 2015–2016 en 2023–2024. Esto explica el eje de −60.000 que vimos el 13/11. Se decide al revisar ese bloque (recortar el gráfico, HonestDiD, composición).

### 1.5 Anotaciones de logs: lo que está y lo que falta

**Está** en `anotaciones.txt`: `tab trat bal` 2024, `tabstat` de ingresos por año, `tab meses_todas empleo_formal`, `pob_base` y grupos de tamaño (`tab grande trat`, `tab terc trat`), `_merge` de tamaño en `pe` (100% = 3) y `fert` (42 UV-año sin tamaño = 0,09%), `es_madre` por año, `grupo_h`, `muestra_f × pre_f` y `g1_f × bal` en EF de mujer.

**No aparecen** (estaban en `extraccion_corregido.md` para anotar a mano):
- [ ] `gduplicates report run_alu_inn anio` del `log_desc_corregido.txt`
- [ ] % de nacimientos de mujeres de 18–35 en 2014 (para la sección de datos)
- [ ] Población RSH por UV (`pob_total_uv`) 2014 y 2024, tratadas vs control. *Parcial:* `desc_lab / uv` trae `pob_base` (2014) por tratamiento y tamaño, pero no 2024.

Ninguno es imprescindible para los resultados. Si no se anotaron, se describe con lo que hay.

### 1.6 Descriptivas: qué trae cada tabla

| Archivo | Tablas |
|---|---|
| `desc_lab` | `por_anio`, `por_anio_bal` (edad, hijos < 5, empleo, ingresos, meses, mudanza, medianas), `cohorte_anio` (n, con hijo < 5, balanceadas, entradas), `n_anios_entrada`, `educacion`, `n_hijos_menor5` (0/1/2/3+), `mudanza_alguna`, `uv` (población 2014 por grupo de tamaño), `uv_hijo5` |
| `desc_fert` | `por_anio`, `por_anio_bal` (nacimientos, `tuvo_hijo`, `es_madre`, `nac_acum`, hijos, edad en 2014), `cohorte_anio`, `nac_por_edad`, `n_anios_entrada`, `mudanza_alguna` |
| `desc_pe` | `por_anio_edad` (niños y tasa de matrícula por edad 0–4), `cohorte_anio`, `uv` (niños por UV) |
| `desc_indm_lab` | `cohorte_anio` por `g1_f` × año × `bal` (incluye `fuera_uv`), `uv_hijo5` con UV fija |
| `desc_indm_fert` | por `g1_f` × año × `bal` (incluye `fuera_uv`) |
| `tend_lab/pe/fert` | promedios por cohorte × año (gráficos de tendencias) |
| `balance_lab` | balance 2014 tratadas vs control (11 variables, con y sin ponderar) |

Están los denominadores para leer el ingreso en %: tratadas 2014 en la muestra laboral, `ingreso_real` = 257.088 e `ingreso_trab` = 461.444 (balanceada: 249.080 y 457.852).

---

## 2. Muestras y descriptivas

### 2.1 Muestra laboral: quiénes son y cuántas hay

**Definición.** Mujeres v60 (60% más vulnerable, clasificadas una vez en su primer año con datos) con algún hijo menor de 5 en algún año 2014–2024. Entran desde el **primer año en que aparecen** en los datos y no salen después. Solo viven en UV **sin jardín en 2014** (`muestra_t1`).

**Tratada / control.** `trat = 1` si la UV donde vive **ese año** recibe un jardín en algún momento entre 2015 y 2024 (`g1 > 0`). Es una característica de la UV, no de la mujer: si se muda, puede cambiar de grupo.

**Madres por año** (fuente: `desc_lab / por_anio`)

| Año | Control | Tratadas | Total | % tratadas |
|---|---|---|---|---|
| 2014 | 365.426 | 59.154 | 424.580 | 13,9 |
| 2015 | 390.092 | 63.142 | 453.234 | 13,9 |
| 2016 | 415.154 | 67.070 | 482.224 | 13,9 |
| 2017 | 426.859 | 69.514 | 496.373 | 14,0 |
| 2018 | 438.275 | 72.269 | 510.544 | 14,2 |
| 2019 | 449.259 | 74.956 | 524.215 | 14,3 |
| 2020 | 459.009 | 77.477 | 536.486 | 14,4 |
| 2021 | 476.234 | 80.984 | 557.218 | 14,5 |
| 2022 | 504.993 | 84.464 | 589.457 | 14,3 |
| 2023 | 507.743 | 84.975 | 592.718 | 14,3 |
| 2024 | 508.052 | 85.941 | 593.993 | 14,5 |

- La muestra crece de 425 mil a 594 mil (+40%) porque cada año entran madres nuevas y, por la regla de entrada, nadie sale.
- El % de tratadas es casi constante (13,9% → 14,5%): las madres nuevas entran en proporciones parecidas en ambos grupos.

**Mujeres únicas y año de entrada** (fuente: `desc_lab / n_anios_entrada`; grupo según la UV del año de entrada)

- **816.836 madres distintas**: 698.991 control y 117.845 tratadas.
- 424.580 (52%) ya están en 2014. Las demás entran después, entre 18 mil y 77 mil por año. Los años con más entradas son **2020** (56 mil) y **2022** (77 mil).

**Años observados por mujer**

| Años | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Control | 33.747 | 34.462 | 84.932 | 56.313 | 55.583 | 48.133 | 43.657 | 57.591 | 28.640 | 42.866 | **213.067** |
| Tratadas | 6.166 | 5.952 | 15.364 | 9.817 | 9.570 | 8.144 | 7.312 | 10.320 | 4.656 | 6.650 | **33.894** |

- **Balanceadas (11 años): 246.961 madres = 30%** del total (30,5% control, 28,8% tratadas). Son la muestra `sa_w_bal`.

**"No salen" no significa "se observan todos los años."** La regla de entrada solo impide que la muestra saque a una madre porque deja de tener un hijo menor de 5. Igual puede faltar algún año: no aparece en el RSH ese año, o vive en una UV que ya tenía jardín en 2014 (fuera de `muestra_t1`). Año de entrada × años observados:

| Entra en | Años posibles | % observadas todos los años posibles |
|---|---|---|
| 2014 | 11 | 58% |
| 2015 | 10 | 56% |
| 2016 | 9 | 53% |
| 2017 | 8 | 55% |
| 2018 | 7 | 59% |
| 2019 | 6 | 63% |
| 2020 | 5 | 67% |
| 2021 | 4 | 75% |
| 2022 | 3 | 90% |
| 2023 | 2 | 93% |
| 2024 | 1 | 100% |

- Mientras más años posibles, más probable es que falte alguno. Por eso las balanceadas son solo el 58% de las que están desde 2014.
- Ninguna madre que entra en 2014 o 2015 se observa un solo año. Todas aparecen también en 2016 o después. **Confirmado por Micaella (16/11):** para estar en la muestra hay que tener una UV válida, y en 2014–2015 la UV no estaba bien asignada. Por eso las madres de esos años solo están si aparecen en 2016, y su UV de 2014–2015 sale de ahí.

### 2.1b Madres y UV por cohorte de tratamiento

La cohorte `g1` es el año en que abre el primer jardín de la UV (`g1 = 0` = nunca tratada). Son **madres-año que viven en una UV de esa cohorte**, no mujeres únicas: la base no trae madres únicas por cohorte, solo por tratadas/control.

| Cohorte | UV (2024) | Madres 2014 | Madres en k = −1 | Madres 2024 |
|---|---|---|---|---|
| Control | 4.132 | 365.426 | — | 508.052 |
| 2015 | 51 | 8.507 | 8.507 | 12.193 |
| 2016 | 61 | 8.330 | 8.882 | 12.282 |
| 2017 | 75 | 13.621 | 15.513 | 18.676 |
| 2018 | 48 | 11.020 | 12.814 | 17.047 |
| 2019 | 39 | 6.082 | 7.655 | 10.143 |
| 2020 | 7 | 849 | 1.074 | 1.542 |
| 2021 | 15 | 2.892 | 3.898 | 4.137 |
| 2022 | 11 | 5.818 | 6.482 | 5.607 |
| 2023 | 8 | 1.564 | 3.646 | 3.612 |
| 2024 | 4 | 471 | 709 | 702 |
| **Total tratadas** | **319** | **59.154** | | **85.941** |

- **Las cohortes 2015–2019 son el grueso:** 274 de las 319 UV tratadas y el 80% de las madres tratadas en 2014. Las de 2020–2024 son pocas UV (4 a 15 cada una).
- Las UV con madres pasan de 299 a 319 tratadas (y de 3.811 a 4.132 control), sobre todo en 2022. Hay UV que antes no tenían ninguna madre de la muestra.
- **Para revisar más adelante:** la cohorte 2022 es la única que pierde madres (6.482 en 2021 → 5.607 en 2024). La cohorte 2023 salta en 2022 (2.612 → 3.646). Las dos cosas pasan en 2022, el año del cambio de cartografía.

### 2.1c Madres tratadas por tiempo de evento k

k = año − cohorte. Cada k lo forman cohortes distintas. Fuente: `desc_lab / cohorte_anio` (madres-año) y `uv_hijo5` (UV); solo tratadas.

| k | Cohortes que aportan | UV | Madres-año | Con hijo < 5 | % con hijo < 5 |
|---|---|---|---|---|---|
| ≤ −5 (agrupado) | 2019–2024 | 198 UV-año | 54.164 | 31.307 | 58 |
| −4 | 2018–2024 | 122 | 31.136 | 17.560 | 56 |
| −3 | 2017–2024 | 193 | 46.470 | 26.055 | 56 |
| −2 | 2016–2024 | 250 | 57.235 | 31.082 | 54 |
| −1 (referencia) | 2015–2024 | 299 | 69.180 | 36.428 | 53 |
| 0 | 2015–2024 | 300 | 71.218 | 35.799 | 50 |
| 1 | 2015–2023 | 298 | 73.346 | 34.844 | 48 |
| 2 | 2015–2022 | 294 | 72.160 | 33.091 | 46 |
| 3 | 2015–2021 | 285 | 69.950 | 31.103 | 44 |
| 4 | 2015–2020 | 274 | 68.143 | 29.172 | 43 |
| 5 | 2015–2019 | 270 | 67.813 | 27.235 | 40 |
| 6 | 2015–2018 | 233 | 59.659 | 22.768 | 38 |
| 7 | 2015–2017 | 187 | 42.837 | 15.688 | 37 |
| 8 | 2015–2016 | 112 | 24.442 | 8.760 | 36 |
| 9 | 2015 | 51 | 12.193 | 4.164 | 34 |

Detalle del agrupado k ≤ −5 (en las regresiones, `rel_t1 < −5` se recodifica a −5): k = −10: 471 · −9: 2.062 · −8: 8.011 · −7: 11.337 · −6: 12.856 · −5: 19.427.

- **k = −1 a 5 es la zona bien poblada:** 270–300 UV y 68–73 mil madres-año por k. Ahí casi todas las cohortes aportan.
- **Los extremos dependen de pocas cohortes.** k = 8–9 lo forman solo las cohortes 2015–2016 (112 y 51 UV); k ≤ −5, solo las cohortes 2019–2024. Esos coeficientes son menos precisos y mezclan cohortes distintas de las del centro.
- **El % con hijo menor de 5 baja con k** (58% → 34%): las mismas madres van envejeciendo con sus hijos. En k = 0, la mitad tiene un hijo en edad de jardín; en k = 9, un tercio. Pasa exactamente igual en las control: por año, el % con hijo < 5 es casi idéntico en ambos grupos (2014: 61,5 control vs 62,2 tratadas; 2019: 47,2 vs 47,4; 2024: 35,1 vs 34,6). Por eso no sesga la comparación, pero sirve para leer magnitudes: **el efecto por madre "expuesta" es más grande que el efecto promedio sobre todas las madres.**

### 2.2a Características de las madres: edad, hijos menores de 5, educación

Fuente: `desc_lab / por_anio`, `n_hijos_menor5`, `educacion`. Grupo según la UV de ese año.

**Edad y número de hijos menores de 5**

| Año | Edad prom. control | Edad prom. tratadas | Mediana (ambas) | Hijos < 5 prom. control | Hijos < 5 prom. tratadas |
|---|---|---|---|---|---|
| 2014 | 27,9 | 28,0 | 27 | 0,68 | 0,69 |
| 2016 | 29,5 | 29,6 | 29 | 0,62 | 0,62 |
| 2019 | 31,8 | 31,9 | 31 | 0,52 | 0,52 |
| 2022 | 34,3 | 34,4 | 34 | 0,44 | 0,44 |
| 2024 | 36,2 | 36,3 | 36 | 0,38 | 0,37 |

- **Tratadas y control son prácticamente iguales** en edad y en hijos todos los años (diferencias de 0,1 años y 0,01 hijos).
- La edad promedio sube **0,8–0,9 años por año**, no 1: entran madres nuevas, más jóvenes, que frenan el envejecimiento.
- Los hijos menores de 5 bajan de 0,68 a 0,38 porque los hijos crecen y salen del rango.

**Distribución de hijos menores de 5 (% de madres)**

| | 2014 C | 2014 T | 2019 C | 2019 T | 2024 C | 2024 T |
|---|---|---|---|---|---|---|
| 0 | 38,5 | 37,8 | 52,8 | 52,6 | 64,9 | 65,4 |
| 1 | 54,8 | 55,4 | 42,9 | 43,0 | 32,4 | 31,9 |
| 2 | 6,4 | 6,5 | 4,2 | 4,2 | 2,7 | 2,6 |
| 3+ | 0,3 | 0,3 | 0,2 | 0,1 | 0,1 | 0,1 |

- Ya en 2014 el 38% no tiene un hijo menor de 5. Son madres que entran por tener un hijo pequeño en otro año (después o antes, dentro de 2014–2024).
- Casi todas las que tienen hijos pequeños tienen **uno solo**. Dos o más es raro (≤ 7%).

**Educación (`per_fic_tipoeducacion_id`, % de madres)**

Códigos según la tabla N° 19 "Tipo de educación" (entregada por Micaella 16/11). La categoría es el tipo de educación que **cursó**, no necesariamente completa, salvo en técnica, IP y universitaria, donde se distingue completa e incompleta. 99 = no sabe / no responde.

Agrupación: Básica o menos = 0–3 · Media CH = 4 y 6 · Media TP = 5 y 7 · Técnica/IP incompleta = 8 y 10 · Técnica/IP completa = 9 y 11 · Universitaria incompleta = 12 · Universitaria completa o más = 13 y 14 · Especial = 15.

% de madres **con información** (sin 99 ni vacíos):

| | 2014 C | 2014 T | 2016 C | 2016 T | 2019 C | 2019 T | 2024 C | 2024 T |
|---|---|---|---|---|---|---|---|---|
| Básica o menos | 20,6 | 19,9 | 17,0 | 16,3 | 15,3 | 14,9 | 13,3 | 12,3 |
| Media CH | 46,3 | 46,2 | 49,4 | 48,6 | 48,8 | 47,3 | 43,1 | 41,8 |
| Media TP | 16,2 | 16,6 | 19,2 | 20,1 | 17,8 | 18,7 | 16,4 | 16,9 |
| Técnica/IP incompleta | 4,9 | 5,1 | 2,4 | 2,6 | 2,5 | 2,8 | 3,4 | 3,5 |
| Técnica/IP completa | 3,2 | 3,6 | 6,1 | 6,6 | 8,1 | 8,9 | 11,6 | 12,6 |
| Universitaria incompleta | 6,9 | 6,6 | 2,3 | 2,4 | 2,5 | 2,5 | 2,9 | 2,9 |
| Universitaria completa o más | 1,7 | 1,6 | 3,3 | 3,1 | 4,9 | 4,7 | 9,2 | 9,9 |
| *Sin información (% del total: 99 + vacío)* | *0* | *0* | *27,9* | *27,4* | *23,1* | *22,5* | *12,5* | *12,5* |

- **Tratadas y control tienen la misma distribución todos los años.** La diferencia más grande es de 1,5 puntos (Media CH 2019). El % sin información también es igual en ambos grupos.
- **Perfil:** cerca de 2/3 tiene educación media (CH o TP) y 1 de cada 5 (2014) tiene básica o menos.
- **Entre años la variable no es comparable:** en 2014 no hay 99 y en 2016 es el 27%. Además, universitaria incompleta cae de 6,9% (2014) a 2,3% (2016), un salto demasiado brusco para ser real. La variable está estandarizada entre FPS y RSH (Micaella, 16/11; en `rsh_uv_panel_2014_2024.do` la `e4` de la FPS se renombra a `per_fic_tipoeducacion_id`), pero la distribución igual cambia en 2016. Probablemente las dos encuestas preguntan o registran distinto. Es una observación, no un error. El aumento de técnica/IP y universitaria completas entre 2016 y 2024 sí puede ser real (madres que terminan estudios y entradas nuevas más educadas).
- **El arreglo del 99:** en el `02` antiguo (`02_laboral_entrada.do`, l. 41) estaba `replace ... = . if == 99`, para el promedio del balance. En el `02` corregido la educación ya no está en el balance, y en el `25` el 99 sale como una categoría más (lo que es correcto para una tabla de frecuencias). Se trata localmente, como en esta tabla. **No afecta ninguna estimación.**

### 2.2b Características laborales: empleo, ingreso, meses

Fuente: `desc_lab / por_anio`. Definiciones (`02` y `25`):
- `empleo_formal` = 1 si tiene ingreso anual > 0 (renta imponible, o cotizaciones dependientes + independientes si no hay renta).
- `ingreso_real` = ingreso anual × factor IPC / 12 → **pesos de 2024 por mes, promediado sobre los 12 meses del año**, con 0 si no trabaja.
- `ingreso_trab` = lo mismo, solo para las que trabajan.
- `meses_todas` = máx(meses con renta, meses cotizados), tope 12, con 0 si no trabaja. `meses_trab` = lo mismo, solo para las que trabajan.

**Ojo con el ingreso:** como es el ingreso **anual** dividido por 12, no es el sueldo de un mes trabajado. Una madre que trabaja 6 meses con un sueldo de 600 mil tiene `ingreso_trab` = 300 mil. Por eso el ingreso sube cuando suben los meses, aunque el sueldo no cambie.

**¿Bajo el salario mínimo? No (pregunta de Micaella, 16/11).** Hay que comparar con el mínimo **del mismo año** llevado a pesos de 2024. El mínimo de 2014 (~210–225 mil de la época) × 1,5644 ≈ **340 mil**. En 2014, las que trabajan: mediana 344 mil, promedio 461 mil. Además, el ingreso es anual / 12. Por mes **trabajado** sería aprox. 461 × 12 / 8,4 ≈ 660 mil (cociente de promedios, aproximado). En 2024: mediana 625 mil y promedio 765 mil, contra un mínimo de 460–500 mil. ¿Por qué pesos de 2024? Es el estándar único acordado el 06/11: comparable entre años y legible como "plata de hoy". El año base no cambia ningún resultado.
> **DISCLAIMER: dato de un año ≠ moneda de un año.** Todos los ingresos están **en pesos de 2024** (moneda), pero cada número corresponde al año del dato. "461 mil en 2014" = lo que se ganaba en 2014, expresado en plata de 2024 (= 295 mil nominales de 2014). Para comparar con el salario mínimo se usa el mínimo **del mismo año**, en la misma moneda:
>
> | | Pesos nominales 2014 | Pesos de 2024 |
> |---|---|---|
> | Mediana ingreso las que trabajan, 2014 | ≈ 220 mil | 344 mil |
> | Promedio ingreso las que trabajan, 2014 | ≈ 295 mil | 461 mil |
> | Salario mínimo 2014 | 210–225 mil | ≈ 330–350 mil |
>
> No se compara con el mínimo de 2024 (500 mil): el mínimo subió más que la inflación entre 2014 y 2024. Conclusión: en 2014 la madre mediana gana alrededor del mínimo (promediando los 12 meses). **Los valores del mínimo de 2014 están de memoria: verificar con la fuente oficial antes del informe.**

**Para el informe:** nombrar la variable "ingreso laboral formal mensual promedio del año" (anual / 12, incluye meses sin trabajo) y reportar efectos también en pesos anuales y en % de las tratadas en 2014.

**Chequeo de consistencia:** `ingreso_real` ≈ `empleo_formal` × `ingreso_trab` (2014 control: 0,553 × 460.746 = 254.800 vs 254.696). Calza.

| Año | Empleo C | Empleo T | Ingreso con ceros C | T | Ingreso trab. C | T | Meses todas C | T | Meses trab. C | T |
|---|---|---|---|---|---|---|---|---|---|---|
| 2014 | 55,3% | 55,7% | 254.696 | 257.088 | 460.746 | 461.444 | 4,63 | 4,67 | 8,38 | 8,38 |
| 2016 | 55,4% | 55,5% | 284.056 | 285.802 | 512.967 | 514.777 | 4,80 | 4,81 | 8,66 | 8,67 |
| 2018 | 54,8% | 55,2% | 308.787 | 310.763 | 563.991 | 563.393 | 4,93 | 4,96 | 9,00 | 9,00 |
| 2019 | 54,0% | 54,3% | 322.885 | 326.832 | 598.071 | 601.636 | 4,95 | 4,99 | 9,17 | 9,19 |
| 2020 | 50,6% | 51,4% | 309.874 | 319.610 | 612.691 | 621.250 | 4,60 | 4,69 | 9,10 | 9,13 |
| 2021 | 53,9% | 55,0% | 351.402 | 369.655 | 652.205 | 671.666 | 5,02 | 5,16 | 9,32 | 9,38 |
| 2022 | 57,2% | 58,7% | 375.460 | 399.981 | 656.038 | 681.693 | 5,38 | 5,56 | 9,40 | 9,48 |
| 2024 | 54,9% | 56,5% | 419.972 | 444.714 | 764.900 | 787.520 | 5,38 | 5,56 | 9,80 | 9,85 |

Medianas: ingreso de las que trabajan 2014 = 344 mil (C) / 348 mil (T); 2024 = 625 mil / 648 mil. Meses de las que trabajan: mediana 10 en 2014, 12 desde 2017.

**Lectura**
1. **Hasta 2019 los grupos son casi iguales** en todo: empleo ±0,4 pp, ingreso con ceros ±4 mil, meses ±0,04.
2. **Desde 2020 se abre una brecha a favor de las tratadas:** empleo +1,6 pp, ingreso con ceros +25 mil, ingreso de las que trabajan +23 mil, meses +0,18 (2022–2024). Es la versión **cruda** de lo que estiman las regresiones (bloque 4). No es todavía un efecto, porque no controla cohortes ni EF de UV.
3. **2020 (COVID):** el empleo cae ~3 pp en ambos grupos (C: 54,0 → 50,6; T: 54,3 → 51,4) y los meses bajan. Se recupera en 2021–2022.
4. **El ingreso de las que trabajan sube 66% en 10 años** (461 mil → 765 mil, control). Las razones: más meses trabajados (8,4 → 9,8), madres de más edad con más experiencia y crecimiento real de salarios. Los EF de año absorben todo lo que es común a ambos grupos.
5. **Las que trabajan, trabajan casi todo el año:** mediana de 12 meses desde 2017. Hay poco espacio para que el jardín aumente los meses de quienes ya trabajan. El margen principal es **pasar de no trabajar a trabajar**.
### 2.3 Muestra balanceada vs completa

Fuente: `desc_lab / por_anio` vs `por_anio_bal`. Balanceada = madres observadas los 11 años (246.961; 30% de las 816.836). Es la muestra de `sa_w_bal`.

**El N de la balanceada cambia levemente por grupo, pero el total no:** control 213.067 (2014) → 212.486 (2024); tratadas 33.894 → 34.475. Suma = 246.961 todos los años. Son las mismas mujeres; unas 600 pasan de UV control a UV tratada al mudarse (el grupo se define por la UV de cada año).

| | 2014 completa | 2014 bal | 2019 completa | 2019 bal | 2024 completa | 2024 bal |
|---|---|---|---|---|---|---|
| Edad (C) | 27,9 | 28,6 | 31,8 | 34,0 | 36,2 | 39,0 |
| % con hijo < 5 (C) | 61,5 | 65,1 | 47,2 | 42,5 | 35,1 | 23,3 |
| Empleo (C) | 55,3 | 53,6 | 54,0 | 53,4 | 54,9 | 54,0 |
| Empleo (T) | 55,7 | 54,4 | 54,3 | 54,3 | 56,5 | 55,6 |
| Ingreso trab. (C, miles) | 461 | 457 | 598 | 631 | 765 | 795 |
| Meses trab. (C) | 8,38 | 8,45 | 9,17 | 9,46 | 9,80 | 10,03 |
| % que cambia de UV en el año (C) | — | — | 6,8 | 2,8 | 6,6 | 2,4 |

**Lectura**
1. **La balanceada es un grupo fijo que envejece:** la edad sube exactamente 1 año por año (28,6 → 39,0). En la completa sube menos porque entran madres jóvenes.
2. **Por eso, el % con hijo menor de 5 cae mucho más:** de 65% a 23%. En 2024, solo 1 de cada 4 madres balanceadas puede usar un jardín. Los efectos de la balanceada en k altos se diluyen más.
3. **En 2014 se parecen a la completa** (empleo 1–2 pp más bajo, ingreso de las que trabajan igual). Con los años, las balanceadas que trabajan ganan más y trabajan más meses (+30 mil, +0,2 meses en 2024): son madres más estables y con más experiencia.
4. **Se mudan mucho menos** (2–3% al año vs 7%). Es esperable, porque estar los 11 años en UV de la muestra exige no salir de ella. Más detalle en el bloque de mudanzas.
5. **Tratadas vs control dentro de la balanceada:** mismo patrón que en la completa. La brecha de empleo es +0,8 pp en 2014, +0,9 en 2019 y +1,5–1,6 en 2022–2024. Ojo: la brecha de 2014 es un poco mayor que en la completa (+0,4).
6. **Para qué sirve:** como las mismas mujeres están todos los años, la balanceada elimina los cambios de composición por **entrada al RSH**. No elimina los cambios por **mudanzas** (grupo según la UV de cada año), aunque estos son menores aquí.

### 2.4 Tabla de balance 2014

Archivo: `RIS/20261116/tablas/tabla_balance_2014.tex` y `.pdf`. Fuente: `balance_lab_corregido` (Panel A) y `desc_lab / educacion` 2014 (Panel B, calculado localmente).

**Cómo se calcula (`02`, l. 157–172):** base UV-año, año 2014, UV con población no vacía. Cada UV = promedio de sus madres. Control = `g1 = 0`; tratada = `g1 > 0`. Sin ponderar y ponderado por `pob_total_uv`. Diferencia normalizada = (media T − media C) / √((var T + var C)/2). Umbral habitual de desbalance: |dif. norm.| ≥ 0,25. **3.811 UV control y 299 tratadas** (las 319 tratadas menos las 20 que no tienen madres de la muestra en 2014).

| Variable | C | T | Dif. norm. | C pond. | T pond. | Dif. norm. pond. |
|---|---|---|---|---|---|---|
| Empleo formal | 0,512 | 0,534 | 0,149 | 0,555 | 0,559 | 0,039 |
| Ingreso con ceros (miles) | 221,5 | 237,0 | 0,124 | 263,0 | 266,5 | 0,034 |
| Ingreso las que trabajan (miles) | 419,8 | 429,6 | 0,058 | 463,4 | 467,7 | 0,032 |
| Meses, todas | 4,17 | 4,38 | 0,142 | 4,67 | 4,69 | 0,018 |
| Meses, las que trabajan | 8,05 | 8,10 | 0,032 | 8,35 | 8,33 | −0,016 |
| Edad | 27,84 | 27,94 | 0,063 | 27,93 | 28,07 | 0,150 |
| Hijos < 5 | 0,66 | 0,68 | 0,143 | 0,68 | 0,69 | 0,157 |
| **Madres por UV** | 96 | 198 | **0,456** | 287 | 548 | **0,522** |
| **Población RSH UV** | 1.075 | 2.088 | **0,461** | 3.202 | 5.610 | **0,479** |
| Densidad niños 0–5 | 0,059 | 0,063 | 0,167 | 0,061 | 0,063 | 0,128 |

Panel B (educación, madres 2014, 365.393 C / 59.149 T): todas las dif. norm. ≤ 0,023 en valor absoluto.

**Lectura**
1. **El único desbalance real es el tamaño:** las UV tratadas tienen el doble de población y de madres (dif. norm. 0,46–0,52). Se abrieron jardines donde vive más gente.
2. **Las madres se parecen:** ninguna característica individual pasa de 0,25. Sin ponderar, empleo, ingreso con ceros, meses e hijos están entre 0,12 y 0,15. **Ponderado, todo lo laboral cae a menos de 0,04.** Es decir, las diferencias sin ponderar vienen de las UV menos pobladas del grupo control (pocas madres, promedios más ruidosos y algo más bajos). Al darle a cada UV un peso proporcional a su población, desaparecen. La versión ponderada es la que se parece a la estimación (que pondera por madres).
3. **Educación, perfectamente balanceada.**
4. **Para el diseño:** la selección está en la **población de la UV**, no en las madres. Los EF de UV absorben la población (casi constante) y la heterogeneidad más/menos poblada (bloque 7) muestra qué pasa en cada grupo.
5. **Comparado con la tabla de octubre** (`RIS/tabla_balance_uv_2014.tex`): ahí empleo sin ponderar daba 0,075 y aquí 0,149. La muestra cambió (regla de entrada, crosswalk corregido, 3.909/422 → 3.811/299 UV). La conclusión es la misma. (edad, educación, hijos menores de 5, empleo, ingreso, meses)
- [ ] 3. Primera etapa
- [ ] 4. Laboral (UV y EF de mujer)
- [ ] 5. Fertilidad (UV y EF de mujer)
- [ ] 6. Mudanzas y composición (`sa_mov`)
- [ ] 7. Heterogeneidad por tamaño de UV
- [ ] 8. HonestDiD

### 2.5 Mudanzas

**Definiciones** (se construyen en el `09_merge_muestra_v60.do`, sobre el panel completo, antes de restringir a `muestra_t1`):
- `mueve24` = 1 si la UV 2024 de la mujer es distinta a la de **su observación anterior**. Solo existe **desde 2017**: en 2014–2016 la UV está anclada a la de 2016, así que no puede haber mudanzas. Si a la mujer le falta un año, compara con el último año en que aparece.
- `cambia_uv24` = 1 si se mudó **alguna vez** entre 2017 y 2024 (máximo de `mueve24` por mujer).
- `fuera_uv` (solo EF de mujer, `08a`/`08b`) = 1 si ese año vive en una UV distinta a su **UV fija** (la de su primer año; la de 2016 si entra en 2014–2015).

#### a) % que cambia de UV cada año (`mueve24`, desc por año)

| Año | Laboral C | Laboral T | Lab. bal. C | Lab. bal. T | Fertilidad C | Fertilidad T |
|---|---|---|---|---|---|---|
| 2017 | 6,9 | 7,4 | 3,2 | 3,3 | 6,1 | 6,5 |
| 2018 | 6,7 | 7,6 | 2,9 | 3,2 | 5,9 | 6,8 |
| 2019 | 6,8 | 7,6 | 2,8 | 2,9 | 6,0 | 6,8 |
| 2020 | 11,9 | 12,0 | 5,1 | 5,2 | 11,5 | 11,9 |
| 2021 | 10,3 | 10,6 | 3,5 | 3,6 | 10,4 | 10,8 |
| **2022** | **27,0** | **26,4** | **13,3** | **11,3** | **26,9** | **26,3** |
| 2023 | 6,3 | 6,1 | 2,2 | 2,2 | 5,5 | 5,3 |
| 2024 | 6,6 | 6,8 | 2,4 | 2,2 | 5,8 | 6,1 |

1. **Año normal: ~6–7% de las madres cambia de UV** (2–3% en la balanceada).
2. **2022: 27%**, cuatro veces lo normal. Es el año del cambio de cartografía y de método del crosswalk (2022–2024 por coincidencia directa con los shapes; 2021 hacia atrás por "votación"). La mayor parte es casi seguro **mudanza falsa** (cambia el código, no la casa). La prueba (`arreglos_20261014/mudanzas_2022.do`: ver si cambia el código RSH) no se corrió. **Sigue pendiente; es para el paper.**
3. **2020–2021: ~11–12%**, casi el doble de lo normal. No se ha revisado. Posibles razones: actualización masiva de domicilios en el RSH por los bonos COVID (IFE) o la imputación por "votación" del crosswalk. **Pendiente, sin explicación verificada.**
4. **Tratadas y control se mudan igual** todos los años (diferencia ≤ 1 pp; 2017–2019, las tratadas +0,5–0,9 pp). Lo importante para el diseño: el salto de 2022 es **igual en ambos grupos** (27,0 vs 26,4), así que los EF de año lo absorben en lo que tiene de común.

#### b) % que se muda alguna vez, 2017–2024 (`cambia_uv24`, una fila por mujer)

| | Laboral no balanceada | Laboral balanceada | Fertilidad no balanceada | Fertilidad balanceada |
|---|---|---|---|---|
| Control | 79,3% (485.924) | 28,7% (213.067) | 72,7% | 28,7% |
| Tratadas | 80,5% (83.951) | 26,2% (33.894) | 74,4% | 26,3% |

- **Las no balanceadas se mudan muchísimo (~80%)**, y hay tres razones que se suman: (i) 2022 por sí solo marca a un cuarto; (ii) `mueve24` se calcula en el panel completo, así que **mudarse a una UV fuera de la muestra** (con jardín en 2014) también cuenta, y es justamente lo que las hace no balanceadas; (iii) si les faltan años, compara con una observación más antigua, con más tiempo para haberse mudado.
- **Las balanceadas: ~27–29% alguna vez**, también inflado por 2022.
- Tratadas ≈ control en las dos.

**¿Es creíble el 80%? Revisión (16/11, a pedido de Micaella)**

*(1) Es coherente con las tasas anuales.* Si una madre tiene probabilidad p de cambiar de UV cada año, la probabilidad de no cambiar nunca es el producto de los años:
- Balanceadas: 3% al año (2017–2024, sin 2022) y 13% en 2022 → no se muda nunca = 0,97⁷ × 0,87 ≈ 0,70 → **se muda alguna vez ≈ 30%**. Calza con el 29% observado.
- No balanceadas: si el total es 7% y las balanceadas 3%, las no balanceadas rondan 9–10% al año y ~35% en 2022 → 0,90⁷ × 0,65 ≈ 0,31 → **≈ 69%**. Más las mudanzas a UV fuera de la muestra, que no están en la tasa anual, se llega cerca del 80%.
→ El 80% **no es un error de cálculo aparte**. La pregunta real es si las **tasas anuales** están infladas.

*(2) Lo que puede inflar las tasas (sin cuantificar):*
- **Duplicados mujer-año.** En el `09_merge_muestra_v60.do`, `mueve24` y `cambia_uv24` se calculan (l. 116–118) **antes** de `duplicates drop rut_inn anio, force` (l. 164). Si una mujer aparece dos veces en un año con UV distintas (por ejemplo, en dos hogares), la comparación con el año anterior toma una de las dos filas al azar y puede marcar una mudanza falsa. Además, `cambia_uv24` toma el máximo **incluyendo las filas duplicadas** que después se borran. El número de duplicados borrados está en `log_09_entrada.txt` del RIS (no se extrajo).
- **Ruido en la UV del RSH:** el código de UV lo registra el municipio, y el crosswalk 2016–2021 asigna por "votación". Un cambio de código sin cambio de casa cuenta como mudanza.
- **2022** (cartografía) y **2020–2021** (sin explicar).
- **La UV es chica** (mediana ~600 personas RSH en 2014): mudarse a pocas cuadras ya puede cambiar de UV. "Cambiar de UV" no es "cambiar de comuna".

*(3) Qué afecta y qué no:*
- **No afecta las estimaciones `sa_w`:** usan la UV de cada año; no usan `mueve24` ni `cambia_uv24`.
- **No le afectan los duplicados a `fuera_uv` (EF de mujer) ni a `tasa_salida`/`tasa_llegada` (`sa_mov`):** se calculan en el `08` y en el `02`, después de borrar duplicados. Sí les afecta el ruido de códigos y 2022.
- **Lo menos confiable es `cambia_uv24` ("alguna vez").** No usarlo como cifra en el informe.

*(4) Para el informe (redacción sutil):*
- Reportar la **tasa anual en años normales** (~7% de las madres cambia de UV de un año a otro; ~3% en la balanceada) y que es **igual en tratadas y control**.
- 2022: "en 2022 cambia la cartografía de las UV, lo que genera cambios de UV que en buena parte no corresponden a mudanzas; el aumento es idéntico en ambos grupos y lo absorben los efectos fijos de año".
- Para el EF de mujer: la fracción fuera de la UV fija por k, como medida de la atenuación del ITT, aclarando que es una **cota superior** de las mudanzas reales.
- **No** reportar el "80% se muda alguna vez".
- *Texto sugerido:* "Entre 2017 y 2024, alrededor de 7% de las madres registra en un año dado una UV distinta a la del año anterior, sin diferencias entre UV tratadas y de control. Esta cifra incluye cambios de registro que no corresponden necesariamente a un cambio de domicilio, en particular en 2022, cuando cambia la cartografía de las unidades vecinales."

*(5) Para el paper (próxima vez en el RIS):* contar duplicados mujer-año en el `09`; recalcular `mueve24` después de deduplicar; contar "idas y vueltas" (A → B → A, señal de ruido); usar `cambia_uv24_s22` (ya existe en la base, sin 2022); correr `mudanzas_2022.do`.

#### c) EF de mujer: % que **ya no vive en su UV fija**, por k (tratadas; promedio ponderado por mujeres)

| k | −5 | −3 | −2 | −1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Laboral, todas | 4,1 | 5,3 | 7,0 | 9,2 | 15,4 | 20,3 | 25,5 | 28,2 | 34,3 | 41,4 | 44,5 | 46,7 | 46,1 | 44,1 |
| Laboral, balanceadas | 4,0 | 4,9 | 6,6 | 8,7 | 14,4 | 19,0 | 23,8 | 26,2 | 31,9 | 38,3 | 41,3 | 43,6 | 42,7 | 41,6 |
| Fertilidad, todas | 3,5 | 4,5 | 6,2 | 8,4 | 14,2 | 18,8 | 23,9 | 27,1 | 33,4 | 40,8 | 44,2 | 46,6 | 46,4 | 45,0 |

Control (nunca tratadas), por año, laboral: 2017 = 6–7% · 2019 = 16–19% · 2021 = 31% · **2022 = 43–45%** · 2024 = 47–50%.

1. **Cómo funciona el EF de mujer:** a cada madre se le asigna para siempre la UV donde estaba al entrar, y su tratamiento es el de **esa** UV. Si se muda, sigue "tratada" según su UV fija aunque ya no viva ahí. Es un **efecto de intención de tratar (ITT)**.
2. **La fracción fuera de la UV fija crece con k:** 9% en k = −1, 15% en k = 0, 34% en k = 4 y **más de 40% desde k = 5**. En los k altos, casi la mitad de las "tratadas" ya no vive cerca del jardín. **El efecto de `sa_indm` en k altos está atenuado por construcción**: es un promedio entre madres que siguen expuestas y madres que se fueron.
3. **Antes de la apertura ya hay mudadas** (4–9% en k = −5 a −1): son las que se mudan entre su entrada y la apertura. Siguen contando como tratadas de su UV fija.
4. **En las control pasa lo mismo y al mismo ritmo** (50% fuera en 2024), con el salto de 2022 (31% → 44%). Así que la atenuación no es un sesgo hacia un lado: **ambos grupos se "diluyen" igual**. El costo es que el ITT es menor que el efecto en quienes siguen expuestas.
5. **Parte de esta "salida" es falsa** (cartografía 2022). La fracción real fuera de la UV fija es menor que la medida.
6. Las balanceadas salen un poco menos (42% vs 44% en k = 9), y fertilidad ≈ laboral.

**Resumen del bloque mudanzas:**
- Las madres se mudan bastante (~7% al año), igual en tratadas y control.
- 2022 tiene un salto por la cartografía, igual en ambos grupos.
- En el EF de mujer, la mitad termina fuera de su UV fija, lo que **atenúa** el efecto en k altos.
- Las estimaciones `sa_mov` (si el jardín **causa** salidas o llegadas) se ven en el bloque 6.

#### Resumen de mudanzas para el informe (acordado con Micaella, 16/11)

**Decisión:** el problema de código y asignación de UV en 2022 se resuelve después, para el paper. En la tesis no se discute. Los promedios anuales se calculan **sin 2022** (2017–2021 y 2023–2024). Esta nota queda solo en este resumen interno.

**Qué se reporta:**
1. **Las mudanzas son frecuentes:** en promedio, **8% de las madres cambia de UV de un año a otro** (control 7,9%, tratadas 8,3%; entre 6% y 12% según el año). En la muestra balanceada, 3% al año. En fertilidad, 7,3% vs 7,8%.
2. **Son iguales en tratadas y control:** la diferencia es de menos de 0,5 pp en promedio. A nivel descriptivo, no hay señal de que las UV con jardín pierdan o atraigan más madres.

**Cómo pueden afectar al estudio:**
1. **Composición (el riesgo principal).** El jardín podría hacer que se muden madres **hacia** las UV tratadas (por ejemplo, madres que quieren trabajar y buscan un jardín cerca) o que **no se vayan** de ellas. Entonces, en la estimación a nivel UV (`sa_w`), parte del cambio en empleo o fertilidad de la UV vendría de **quién vive ahí** y no de que el jardín cambie el comportamiento de las madres. Esto se prueba con:
   - `sa_mov` (bloque 6): ¿cambian la tasa de llegada, la tasa de salida o el número de madres de la UV después de la apertura?
   - **EF de mujer (`sa_indm`):** sigue a la misma mujer en su UV fija, así que su resultado no puede venir de mujeres que llegan o se van.
2. **Atenuación en el EF de mujer.** Quien se muda sigue con el tratamiento de su UV fija aunque ya no viva cerca del jardín. El efecto es de intención de tratar y es **menor** que el efecto en quienes siguen expuestas. Para k ≥ 5, alrededor de 40% de las tratadas vive fuera de su UV fija (en las control la proporción es parecida).
3. Como las mudanzas son iguales en ambos grupos, **no hay un sesgo evidente** a nivel descriptivo. La prueba formal es `sa_mov`.

*Texto sugerido:* "Las mudanzas entre unidades vecinales son frecuentes: en promedio, 8% de las madres reside en una UV distinta a la del año anterior, una proporción similar en UV tratadas (8,3%) y de control (7,9%). Las mudanzas pueden afectar la interpretación de los resultados si la apertura de un jardín induce a ciertas madres a llegar a la UV o a permanecer en ella: en ese caso, parte del efecto estimado a nivel de UV reflejaría cambios en la composición de las madres y no en su comportamiento. La sección X evalúa directamente este canal, estimando el efecto de la apertura sobre las tasas de llegada y salida de madres, y la especificación con efectos fijos de mujer, que sigue a cada madre en su UV de origen, elimina este canal por construcción."

### 2.6 Muestra de fertilidad

#### 2.6a Quiénes son y cuántas hay

**Definición (`01`, l. 18–30):** mujeres v60 de la base de fertilidad, **tengan o no hijos**, con **18 a 35 años en 2014**. La edad en 2014 se calcula hacia atrás desde la primera vez que aparecen: `edad14 = edad del primer año − (primer año − 2014)`. Edad **fija**: en 2024 tienen entre 28 y 45. Igual que en la laboral, solo UV sin jardín en 2014 (`muestra_t1`), entran desde su primer año en los datos y el grupo T/C se define por la UV de cada año.

**Mujeres por año** (`desc_fert / por_anio`)

| Año | Control | Tratadas | Total | % tratadas |
|---|---|---|---|---|
| 2014 | 484.979 | 77.292 | 562.271 | 13,7 |
| 2016 | 522.165 | 83.203 | 605.368 | 13,7 |
| 2019 | 537.629 | 88.246 | 625.875 | 14,1 |
| 2021 | 588.943 | 98.238 | 687.181 | 14,3 |
| 2022 | 632.975 | 103.816 | 736.791 | 14,1 |
| 2024 | 631.742 | 104.183 | 735.925 | 14,2 |

- **1.022.069 mujeres distintas** (876.981 C / 145.088 T). Es más grande que la laboral (816.836) porque incluye a las que no tienen hijos.
- **También crece (+31%)** aunque la edad sea fija: son mujeres que ya tenían 18–35 en 2014 pero **aparecen en el RSH después**. 562 mil están desde 2014; las demás entran después, con picos en 2020–2022 (79–102 mil por año), igual que en la laboral.
- **Edad en 2014: promedio 25,8**, igual en ambos grupos y estable entre años (las que entran tarde tienen la misma edad de 2014 en promedio).
- **Balanceadas (11 años): 301.834 = 29,5%** (261.181 C / 40.653 T). De las que están desde 2014, el 54% se observa todos los años.
- % tratadas casi constante (13,7 → 14,2): la entrada no desequilibra los grupos.

**Por cohorte** (mujeres-año en UV de cada cohorte)

| Cohorte | 2014 | k = −1 | 2024 |
|---|---|---|---|
| 2015 | 10.890 | 10.890 | 14.237 |
| 2016 | 10.810 | 11.176 | 14.265 |
| 2017 | 17.849 | 19.291 | 22.398 |
| 2018 | 14.649 | 15.827 | 21.816 |
| 2019 | 7.991 | 9.045 | 12.133 |
| 2020 | 1.171 | 1.386 | 2.364 |
| 2021 | 3.696 | 4.474 | 4.842 |
| 2022 | 7.511 | 7.607 | 6.597 |
| 2023 | 2.080 | 4.619 | 4.574 |
| 2024 | 645 | 977 | 957 |

**Por k (tratadas):** ≤ −5: 68.407 · −4: 39.358 · −3: 58.638 · −2: 71.343 · −1: 85.292 · 0: 86.754 · 1: 88.270 · 2: 86.526 · 3: 84.347 · 4: 82.936 · 5: 82.338 · 6: 72.528 · 7: 50.850 · 8: 28.600 · 9: 14.237.

- Misma estructura que la laboral, con ~20% más de observaciones: k = −1 a 5 bien poblados (82–88 mil); k = 8–9 solo cohortes 2015–2016.
- Se repiten las rarezas de 2022: la cohorte 2022 pierde mujeres (7.607 → 6.597) y la 2023 salta (2.080 en 2014 → 4.619 en k = −1). Se dejan para el paper (problema de asignación de 2022).

#### Nota para pensar: picos de entrada en 2020 y 2022 (Micaella, 16/11)

- **2020:** más mujeres se inscriben en el RSH durante la pandemia para recibir las ayudas (IFE y otras). Son entradas reales al registro, no un problema de los datos. Probablemente explica también parte del salto de cambios de UV de 2020–2021: actualización masiva de domicilios.
- **2022:** es el problema de asignación de UV. Desde 2022 las UV están "bien" asignadas, así que pueden **entrar** a la muestra mujeres que antes estaban mal codificadas en una UV excluida (con jardín en 2014, fuera de `muestra_t1`).
- **Debería pasar lo mismo al revés:** mujeres que antes estaban mal codificadas en una UV de la muestra y que desde 2022 quedan en una UV excluida, y **salen**. Si las dos cosas se compensan, no hay salto neto. El salto neto positivo de 2022 sugiere que **entran más de las que salen**. Pendiente entender por qué la corrección sería asimétrica.
- Conecta con la cohorte 2022 que pierde mujeres y la 2023 que gana en 2022 (2.1b, 2.6a). Es el mismo fenómeno de reasignación.
- Para la tesis no se resuelve. Para el paper: contar en el RIS cuántas mujeres pasan de UV excluida a UV de la muestra en 2022 y cuántas al revés.

#### 2.6b Características de fertilidad

Fuente: `desc_fert / por_anio`, `por_anio_bal`, `nac_por_edad`. Variables (vienen de la base de fertilidad):
- `tuvo_hijo` = 1 si tuvo un hijo **ese año** (flujo).
- `nac_acum` = nacimientos acumulados **desde 2014** (en 2014 = `tuvo_hijo`).
- `hijos_pre2014` = hijos nacidos antes de 2014 (stock inicial).
- `hijos_total` = todos los hijos a la fecha (≈ `hijos_pre2014` + `nac_acum`).
- `es_madre` = 1 si `hijos_total` > 0 (acumulada: una vez madre, siempre madre).

**Chequeo de consistencia:** 2014 control: `hijos_pre2014` + `tuvo_hijo` = 0,931 + 0,084 = 1,015 ≈ `hijos_total` 1,015. Calza. En la balanceada, `hijos_pre2014` es **constante** entre años (1,072 en control), como debe ser, porque son las mismas mujeres.

| Año | % tuvo hijo C | T | Nacimientos (C+T) | % es madre C | T | Nac. acum. C | T | Hijos totales C | T |
|---|---|---|---|---|---|---|---|---|---|
| 2014 | 8,4 | 8,6 | 47.353 | 61,1 | 61,8 | 0,084 | 0,086 | 1,01 | 1,04 |
| 2016 | 7,4 | 7,4 | 44.816 | 65,8 | 66,4 | 0,230 | 0,232 | 1,14 | 1,16 |
| 2019 | 6,1 | 6,1 | 38.109 | 70,7 | 71,8 | 0,404 | 0,412 | 1,31 | 1,34 |
| 2021 | 4,8 | 4,9 | 33.189 | 68,3 | 69,5 | 0,457 | 0,466 | 1,29 | 1,32 |
| 2022 | 4,8 | 4,8 | 35.117 | 68,2 | 69,7 | 0,488 | 0,501 | 1,30 | 1,33 |
| 2024 | 3,4 | 3,5 | 25.122 | 70,6 | 72,6 | 0,561 | 0,578 | 1,37 | 1,41 |

Balanceada: % tuvo hijo 9,2 → 3,0; es madre 69% → 83%; nac. acum. 2024 = 0,63 (C) / 0,64 (T).

**Lectura**
1. **La probabilidad de tener un hijo cae de 8,4% a 3,4% al año.** Es la edad: un grupo fijo que pasa de 26 a 36 años en promedio va saliendo de las edades más fértiles. También puede influir la caída general de la natalidad en Chile en esos años. Los EF de año absorben ambas cosas.
2. **En 10 años, cada mujer tiene en promedio ~0,56 hijos nuevos** (0,63 en la balanceada).
3. **`es_madre` sube de 61% a ~71%,** pero en la muestra completa **baja en 2021–2022** (70,5 → 68,2). Son las mujeres que entran a la muestra en esos años (pandemia, 2022), con menos hijos en promedio. En la balanceada sube sin cortes (69 → 83%).
4. **`tuvo_hijo` es igual en tratadas y control todos los años** (diferencia ≤ 0,2 pp), en la completa y en la balanceada.
5. **El stock de hijos es algo mayor en tratadas, desde antes:** `hijos_pre2014` +0,02 (completa) a +0,026 (balanceada), y `es_madre` +0,8–0,9 pp en 2014. Es una diferencia de **nivel previa al tratamiento**, chica, que los EF de UV absorben. En la balanceada se mantiene constante (es madre: +0,9 → +1,1 pp; hijos totales: +0,027 → +0,031). En la completa crece (es madre +0,8 → +2,0 pp), pero es composición de las que entran, no un efecto. Lo que importa es la regresión (bloque 5).

**Nacimientos por edad de la madre (% de los nacimientos del año)**

| Año | < 20 | 20–24 | 25–29 | 30–34 | 35–39 | 40+ |
|---|---|---|---|---|---|---|
| 2014 | 10,6 | 32,0 | 30,0 | 23,9 | 3,6 | — |
| 2019 | — | 12,1 | 36,1 | 31,3 | 18,4 | 2,1 |
| 2024 | — | — | 17,8 | 45,6 | 28,0 | 8,6 |

Tasa de natalidad por edad (2014): máxima entre 25 y 30 años (~9,5–9,9%). En 2024 la más alta es 5,6% (30 años).

- Como la edad es fija, los nacimientos se van moviendo hacia edades mayores: en 2024, el 37% es de madres de 35 años o más.
- **Edades fuera de rango (< 1%):** cada año, entre 0,6% y 1% de las observaciones tiene una edad que no calza con 18–35 en 2014 (por ejemplo, 22 o 41–48 años en 2019). Probablemente es la fecha en que se registra la edad (±1 año) o errores de fecha de nacimiento entre años. Casi no tienen nacimientos. No afecta los resultados.

**Pendiente (no se anotó en el RIS):** % de todos los nacimientos v60 que son de mujeres de 18–35 en 2014 (para justificar la muestra).

### 2.7 Muestra de primera etapa (niños)

**Definición:** niños de 0 a 4 años, hijos de madres v60, que viven (con su madre) en UV sin jardín en 2014. Unidad: niño-año. `matriculado` = 1 si tiene matrícula parvularia **ese año en cualquier establecimiento** (jardín JUNJI/Integra, sala cuna, o pre-kínder/kínder en un colegio). `edad = año − año de nacimiento` (edad calendario). La estimación es a nivel UV-año: `tasa_matricula` = proporción de los niños de la UV que están matriculados, ponderada por `n_ninos`.

**Ojo con la edad:** es la edad que el niño cumple en el año, no la edad al corte de marzo. Un niño nacido en noviembre aparece con "1 año" en un año en el que pasó la mayor parte con 0. Las tasas por edad mezclan un poco las edades vecinas.

**Niños por año**

| | 2014 | 2016 | 2019 | 2022 | 2024 |
|---|---|---|---|---|---|
| Control | 249.974 | 256.656 | 232.140 | 222.129 | 192.766 |
| Tratadas | 41.004 | 41.621 | 38.821 | 36.881 | 32.093 |
| Total | 290.978 | 298.277 | 270.961 | 259.010 | 224.859 |

- **El número de niños baja 23%** (291 mil → 225 mil), sobre todo los de 0 años (55 mil → 37 mil). Es la caída de la natalidad que vimos en fertilidad. Al revés que las muestras de mujeres, aquí no hay regla de entrada que haga crecer la muestra: cada año, los niños de 0–4 son los que hay.
- Tratadas ≈ 14% de los niños, todos los años.

**UV y niños por UV:** 3.768 UV control y 299 tratadas en 2014 → 4.053 y 318 en 2024 (más UV desde 2022). **Niños por UV: tratadas 137 vs control 66 en 2014** (medianas 74 vs 35). Es el desbalance de tamaño de la tabla de balance. Baja en ambos grupos (101 vs 48 en 2024).

**Tasa de matrícula por edad (%)**

| Edad | 2014 C | 2014 T | 2019 C | 2019 T | 2024 C | 2024 T |
|---|---|---|---|---|---|---|
| 0 | 1,2 | 1,2 | 1,6 | 1,6 | 1,5 | 1,6 |
| 1 | 12,6 | 11,5 | 16,4 | 17,4 | 19,0 | 19,3 |
| 2 | 24,0 | 21,7 | 29,5 | 32,0 | 35,5 | 37,5 |
| 3 | 40,7 | 37,9 | 45,2 | 47,6 | 50,8 | 53,1 |
| 4 | 72,0 | 70,2 | 72,9 | 74,2 | 73,7 | 75,6 |

**Tasa total (0–4):**

| | 2014 | 2016 | 2017 | 2019 | 2020 | 2021 | 2022 | 2024 |
|---|---|---|---|---|---|---|---|---|
| Control | 31,2 | 32,9 | 34,3 | 35,5 | 33,2 | 32,1 | 34,3 | 38,8 |
| Tratadas | 29,8 | 32,9 | 34,8 | 37,1 | 34,9 | 33,8 | 35,7 | 40,3 |
| T − C | −1,4 | 0,0 | +0,5 | +1,6 | +1,7 | +1,7 | +1,4 | +1,5 |

**Lectura**
1. **La matrícula crece mucho con la edad:** ~1% a los 0 años, 12–19% a los 1, 22–38% a los 2, 38–53% a los 3 y ~70–76% a los 4. Los 4 años incluyen el nivel de transición (pre-kínder), que también ofrecen los colegios. Por eso es alta en todas partes.
2. **Sube en el tiempo en ambos grupos** (31% → 39%), con una caída en 2020–2021 (COVID: jardines cerrados).
3. **Tratadas vs control, en bruto:** en 2014 las tratadas tienen **1,4 pp menos** de matrícula (menos a todas las edades de 1 a 4). En 2016 se igualan, y desde 2017 quedan **por encima, +1,5 pp**. Es la versión cruda de la primera etapa: las UV que reciben jardín pasan de estar por debajo a estar por encima. No es todavía un efecto. Lo estimado viene en el bloque 3.
4. **Para el diseño:** que las tratadas partan **por debajo** es coherente con que los jardines se abran donde falta oferta. Es una diferencia de **nivel** que los EF de UV absorben. Lo que importa es si las **tendencias** antes de la apertura son paralelas (pre-tendencias del bloque 3).
5. **Dónde puede actuar el jardín:** en las edades 1–3, donde la matrícula es baja y hay espacio para crecer. A los 0 años casi nadie va; a los 4 casi todos van igual (transición).

**Por k (niños-año en UV tratadas):** ≤ −5: 34.570 · −4: 19.465 · −3: 28.795 · −2: 34.306 · −1: 40.233 · 0: 39.374 · 1: 38.291 · 2: 36.197 · 3: 34.011 · 4: 31.802 · 5: 29.673 · 6: 24.722 · 7: 16.962 · 8: 9.438 · 9: 4.495.

**Pendiente (no se anotó en el RIS):** `gduplicates report run_alu_inn anio` (niños con dos matrículas el mismo año).

### 2.8 Muestras con efecto fijo de mujer (`sa_indm`)

**Cómo se arma (`08a`, l. 57–85; `08b`, igual):**
1. Base: la misma de la laboral (o fertilidad), pero **todas las filas de cada mujer**, aunque algún año viva en una UV excluida.
2. **UV fija** = la UV de su **primer año con UV** (para las que entran en 2014–2015, la de 2016). Su cohorte `g1_f` es la de esa UV, para siempre.
3. Se queda solo con mujeres cuya **UV fija está en la muestra** (sin jardín en 2014, `muestra_f = 1`) y, si la UV fija es tratada, que **entren antes de la apertura** (`pre_f = 1`).
4. Todas las filas de la mujer pasan a tener la UV fija. `fuera_uv` mide cuándo no vive ahí (sección 2.5c).
5. **Balanceada (`bal`)** = entra en 2014 **y** se observa los 11 años, **en cualquier UV**. Esto es distinto a la balanceada a nivel UV, que exige estar los 11 años en UV de la muestra.

**Cuántas quedan** (de las anotaciones del log y `desc_indm_*`)

| | Laboral | Fertilidad |
|---|---|---|
| Mujer-años con UV fija excluida (fuera) | 10.273.937 | 11.917.051 |
| Mujer-años tratadas que entran después de la apertura (fuera) | 79.568 | 96.327 |
| **Mujer-años que quedan** | **5.611.338** (N regresión 5.609.254) | **6.951.393** (N 6.947.019) |
| Mujeres distintas | 584.721 (515.474 C / 69.247 T) | 754.518 (668.112 C / 86.406 T) |
| Balanceadas | 357.063 (307.131 C / 49.932 T) | 431.345 (372.017 C / 59.328 T) |
| UV fijas (`gunique uv_fija`) | 4.289 | 4.316 |

- Hay **menos mujeres** que en la muestra UV (585 mil vs 817 mil en la laboral): salen las que **aparecen por primera vez** en una UV excluida, aunque después se muden a una UV de la muestra.
- Hay **más balanceadas** (357 mil vs 247 mil): aquí basta con estar los 11 años en cualquier UV.

**Mujeres tratadas por año: casi fijas.** Tratadas: 59.154 (2014) → ~66.000 desde 2017, sin crecer. Control: 365.426 → 491.767. La razón es la **regla de entrada asimétrica**: una mujer de UV tratada solo entra si aparece **antes** de la apertura, mientras que una de UV control entra cualquier año. Desde que abren los jardines (2015–2019), casi no entran tratadas nuevas.

**Consecuencia: la composición se separa en la muestra no balanceada.** % con hijo menor de 5:

| | No balanceada C | No balanceada T | Balanceada C | Balanceada T |
|---|---|---|---|---|
| 2014 | 49,6 | 49,2 | 63,7 | 64,6 |
| 2019 | 53,9 | 51,8 | 44,1 | 43,7 |
| 2024 | 51,8 | **44,3** | 24,9 | 24,2 |

- **No balanceada:** las control se renuevan con madres jóvenes que entran tarde (≈ 52% con hijo < 5 en 2024); las tratadas no (44%). En 2024 hay **7,5 pp menos** de tratadas con hijo pequeño. En fertilidad pasa algo parecido con la edad: tratadas 0,5 años más jóvenes en 2024.
- **Balanceada:** idénticas todos los años (24,9 vs 24,2). **No tiene la asimetría.**
- **Implicancia:** en `sa_indm` (no balanceada), los k altos comparan tratadas con menos hijos pequeños contra control con más. Eso puede **achicar** el efecto en empleo (menos tratadas que pueden usar el jardín) o meter diferencias de composición. **`sa_indm_bal` es la versión limpia** de esta especificación. Si las dos dan lo mismo, la asimetría no importa.

**Características de las madres** (empleo, ingreso) en 2014: iguales a la muestra UV (empleo 55,3 vs 55,7; ingreso trab. 460 mil en ambos). Después, la brecha T − C en empleo va de 0 a +1,5 pp desde 2018 (2021: 0,0; 2024: +1,5), un patrón parecido al de la muestra UV pero más irregular.

**Por k (tratadas, laboral):** ≤ −5: 54.176 · −4: 31.214 · −3: 46.411 · −2: 57.067 · −1: 68.097 · 0: 67.606 · 1: 66.585 · 2: 63.393 · 3: 55.777 · 4: 52.265 · 5: 50.387 · 6: 43.856 · 7: 31.353 · 8: 16.589 · 9: 8.134. Fertilidad: −1: 84.046 · 0: 83.060 · 5: 59.962 · 9: 9.873. Caen más rápido con k que en la muestra UV, porque las tratadas no se renuevan.

---

**Bloque 2 cerrado (16/11).** Pendientes que salieron: confirmar el mínimo de 2014; duplicados del `09` (paper); asignación UV 2022 (paper); % nacimientos 18–35; `gduplicates` de niños.

---

## 3. Primera etapa: ¿el jardín aumenta la matrícula?

**Qué se estima (`03`):** Sun y Abraham (`eventstudyinteract`), a nivel UV-año. Resultado: `tasa_matricula` (proporción de niños 0–4 de madres v60 de la UV con matrícula parvularia ese año). EF de UV y de año; control = UV nunca tratadas; ponderado por `n_ninos`; errores agrupados por UV. Referencia: k = −1. k ≤ −5 agrupado.
- `sa_w`: muestra completa. N = 45.788 UV-año, 4.422 UV.
- `sa_w_bal`: panel balanceado en tiempo de evento. Solo cohortes 2016–2020, cada una observada de k = −2 a k = 4 (las nunca tratadas, todas). N = 43.939, 4.325 UV.
- Media de las control (`media_ctr`, ponderada, todos los años) = **34,0%**.

Gráfico: `graficos/pe_matricula.pdf` / `.png`.

| k | `sa_w` b (pp) | ee | IC 95% | `sa_w_bal` b (pp) | ee |
|---|---|---|---|---|---|
| ≤ −5 | 0,42 | 1,12 | [−1,78; 2,62] | | |
| −4 | 0,47 | 0,61 | [−0,73; 1,66] | | |
| −3 | 0,08 | 0,41 | [−0,73; 0,89] | | |
| −2 | 0,31 | 0,31 | [−0,29; 0,92] | 0,36 | 0,34 |
| −1 | 0 (ref.) | | | 0 (ref.) | |
| 0 | **2,72** | 0,40 | [1,94; 3,50] | **2,94** | 0,49 |
| 1 | **3,26** | 0,42 | [2,45; 4,08] | **3,11** | 0,50 |
| 2 | **3,29** | 0,44 | [2,43; 4,15] | **3,45** | 0,53 |
| 3 | **3,02** | 0,47 | [2,09; 3,94] | **3,34** | 0,55 |
| 4 | **3,00** | 0,49 | [2,04; 3,95] | **3,14** | 0,54 |
| 5 | **3,05** | 0,53 | [2,00; 4,10] | | |
| 6 | **3,10** | 0,59 | [1,94; 4,26] | | |
| 7 | **2,88** | 0,59 | [1,72; 4,04] | | |
| 8 | **2,28** | 0,81 | [0,70; 3,86] | | |
| 9 | 2,43 | 1,30 | [−0,13; 4,98] | | |

**Pruebas con la V (calculadas localmente):**
- **Pre-tendencias conjuntas** (k ≤ −5, −4, −3, −2 = 0): χ²(4) = 1,59, **p = 0,81**. En `sa_w_bal` (solo k = −2): p = 0,29.
- **Efecto promedio k = 0 a 4:** `sa_w` = **3,06 pp (ee 0,35)**; `sa_w_bal` = **3,20 pp (ee 0,42)**.
- Promedio k = 5 a 9 (`sa_w`): 2,75 pp (ee 0,57). Promedio k = 0 a 9: 2,90 pp (ee 0,42).

**Lectura**
1. **Antes de la apertura no pasa nada:** los cuatro coeficientes previos son chicos (0,1 a 0,5 pp), sin tendencia y no significativos, y la prueba conjunta no rechaza (p = 0,81). Recordar que en bruto las tratadas partían 1,4 pp **abajo** (sección 2.7): esa diferencia de nivel la absorbe el EF de UV, y lo que se ve aquí es que **la tendencia** previa era la misma.
2. **El efecto aparece el mismo año de la apertura** (k = 0: +2,7 pp) y se estabiliza en **~3 pp**, que se mantienen hasta k = 7. En k = 8–9 baja un poco y se vuelve impreciso (solo cohortes 2015–2016).
3. **Magnitud, partiendo del nivel (redacción acordada 16/11):** el año antes de la apertura (k = −1), la matrícula en las UV tratadas era **31,7%** (`desc_pe / cohorte_anio`, tratadas en k = −1: 12.759 de 40.233 niños). En los 5 años siguientes (k = 0 a 4) fue **36,1%** en promedio: subió **4,4 pp** en bruto. De esos 4,4 pp, unos **1,3 pp habrían ocurrido igual** (la matrícula también subía en las UV control), y **3,1 pp son el efecto del jardín**. Sin jardín, la matrícula habría llegado a ~33%; con jardín llegó a ~36%. → **El jardín aumenta la matrícula en 3,1 pp, un 10% respecto del nivel previo (31,7%).** En niños: en k = −1 había ~135 niños de 0–4 por UV tratada (40.233 / ~299 UV), así que 3,1 pp ≈ **4 niños más matriculados por UV**.
   (La `media_ctr` de 34% es el promedio de las UV control en todos los años; no es el punto de partida de las tratadas, así que no se usa como base.)
4. **Balanceado = completo:** 3,20 vs 3,06 pp. El efecto no viene de cambios de composición entre cohortes.
5. **¿Por qué "solo" 3 pp?** Es un efecto **neto** sobre **todos** los niños 0–4 de madres v60 de la UV:
   - incluye edades donde el jardín casi no puede mover la matrícula (0 años: ~1%; 4 años: ~73% con transición en colegios);
   - un niño que se cambia de otro jardín al nuevo no suma;
   - el jardín también atiende niños de otras UV y de hogares no v60.
   En una UV tratada promedio (~137 niños de 0–4 en 2014), 3 pp ≈ **4 niños más matriculados**. El efecto por edad (1–3) no se estimó en esta extracción (`27_primera_etapa_edad_corregido.do` queda para el paper).
6. **Para el resto de la tesis:** la primera etapa es clara y estable. Es la condición para leer los efectos en empleo y fertilidad como efectos del **acceso** al jardín. Como solo mueve ~3 de cada 100 niños, los efectos en las madres (promedio de todas las madres de la UV) **deberían ser chicos**.

---

## 4. Resultados laborales

Estimación (`02`): Sun y Abraham a nivel UV-año, EF de UV y año, control = nunca tratadas, ponderado por `n_mujeres` (`n_con_ingreso` en los resultados "de las que trabajan"), errores agrupados por UV. `sa_w` controla por la edad promedio de las madres de la UV (`covariates(per_edad)`). `sa_w_bal` no lo hace: son las mismas mujeres, su edad sube 1 año por año en todas las UV y la absorben los EF.

### 4.1 Empleo formal

N `sa_w` = 46.427 UV-año (4.448 UV); `sa_w_bal` = 45.425 (4.326 UV). `media_ctr` = 54,6% (53,4% bal). Gráfico: `graficos/lab_empleo.pdf`.

| k | `sa_w` b (pp) | ee | p | `sa_w_bal` b (pp) | ee | p |
|---|---|---|---|---|---|---|
| ≤ −5 | 0,90 | 0,55 | 0,10 | **1,78** | 0,73 | 0,015 |
| −4 | −0,32 | 0,44 | 0,46 | 0,33 | 0,57 | 0,56 |
| −3 | −0,10 | 0,29 | 0,72 | 0,28 | 0,35 | 0,42 |
| −2 | 0,12 | 0,21 | 0,58 | 0,17 | 0,26 | 0,52 |
| 0 | 0,09 | 0,18 | 0,64 | 0,27 | 0,21 | 0,19 |
| 1 | 0,52 | 0,28 | 0,06 | **0,62** | 0,29 | 0,03 |
| 2 | **0,61** | 0,31 | 0,049 | **0,96** | 0,34 | 0,005 |
| 3 | **0,83** | 0,36 | 0,02 | **1,13** | 0,41 | 0,005 |
| 4 | **1,04** | 0,37 | 0,005 | **1,44** | 0,43 | 0,001 |
| 5 | **1,24** | 0,38 | 0,001 | **1,40** | 0,46 | 0,002 |
| 6 | **1,44** | 0,44 | 0,001 | **1,60** | 0,52 | 0,002 |
| 7 | **2,20** | 0,56 | < 0,001 | **2,23** | 0,63 | < 0,001 |
| 8 | **1,75** | 0,57 | 0,002 | **2,34** | 0,70 | 0,001 |
| 9 | 1,47 | 0,81 | 0,07 | **2,50** | 0,91 | 0,006 |

**Pruebas (locales, con la V):**

| | `sa_w` | `sa_w_bal` |
|---|---|---|
| Pre conjunta (≤ −5 a −2) | χ²(4) = 6,69, p = 0,15 | χ²(4) = 6,23, p = 0,18 |
| Pre conjunta sin el agrupado (−4 a −2) | p = 0,58 | p = 0,87 |
| Promedio k = 0–4 | **0,62 pp (ee 0,25)** | **0,89 pp (ee 0,28)** |
| Promedio k = 5–9 | **1,62 pp (ee 0,43)** | **2,02 pp (ee 0,50)** |
| Promedio k = 0–9 | 1,12 pp (ee 0,30) | 1,45 pp (ee 0,35) |

**Nivel (tratadas, `tend_lab`):** empleo en k = −1 = **54,8%**. Observado k = 0–4 = 54,7%; k = 5–9 = 55,7%. Madres por UV tratada en k = −1 ≈ 231.

**Lectura**
1. **Antes de la apertura, plano entre k = −4 y −2** (p = 0,58 y 0,87). El agrupado **k ≤ −5 es positivo** (0,9 pp, no significativo en `sa_w`; 1,8 pp, p = 0,015 en `sa_w_bal`). Es el mismo "bulto" lejano de extracciones anteriores (en CS se ubicaba en k ≤ −6): lo forman solo las cohortes 2019–2024, muy lejos de su apertura. La prueba conjunta con él no rechaza (p = 0,15 / 0,18). Se revisa con HonestDiD (bloque 8).
2. **El efecto no es inmediato: crece gradualmente.** En k = 0 es ~0. Sube a 0,5–0,6 pp en k = 1–2, ~1 pp en k = 4, y 1,2–2,2 pp en k = 5–8. Contrasta con la matrícula, que salta entera en k = 0.
3. **Balanceada ≥ completa en todos los k** (k = 0–4: 0,89 vs 0,62; k = 5–9: 2,0 vs 1,6). El efecto **no viene de la entrada de madres nuevas**. Si algo, la entrada lo diluye un poco.
4. **Magnitud, partiendo del nivel:** antes de la apertura, el **54,8%** de las madres de UV tratadas tenía empleo formal. En los primeros 5 años se mantuvo en ~54,7%, cuando sin jardín habría bajado a ~54,0% → efecto **+0,6 pp (1% relativo)**. En los años 5 a 9 llegó a 55,7%, contra ~54,1% sin jardín → **+1,6 pp (3% relativo)**. En madres: con ~231 madres por UV tratada, +0,6 pp ≈ **1,4 madres más con empleo formal por UV** en los primeros años, y +1,6 pp ≈ **3,7 madres** después. *Matiz:* en k = 0–4 solo ~50% de las madres tiene hijo < 5. **Si** el efecto viniera solo de ellas, sería ~+1,3 pp en las que pueden usar el jardín (ilustración, no estimación). El +0,6 pp es un promedio diluido.
   *En una línea:* el jardín aumenta el empleo formal de las madres de la UV, desde un 54,8% previo, en 0,6 pp durante los primeros cinco años y en 1,6 pp entre los años 5 y 9 (1% y 3% más, o 1,4 y 3,7 madres más por UV).
5. **¿Por qué gradual?** No se prueba aquí, pero hay explicaciones coherentes con las descriptivas:
   - el jardín se va llenando o se va conociendo;
   - las madres tardan en encontrar trabajo formal;
   - las cohortes de madres que tienen hijos **después** de la apertura son las que lo usan desde el principio.
   Además, el % de madres con hijo < 5 **baja** con k (2.1c): el efecto por madre que puede usar el jardín crece todavía más de lo que muestra el gráfico.
6. **Comparado con la primera etapa** (orden de magnitud, no IV): ~4 niños más matriculados por UV, y entre 1,4 y 3,7 madres más empleadas. Es plausible: no todas las madres de un niño que entra al jardín pasan a un empleo formal, y el efecto en empleo se acumula en el tiempo.

**Decisión de presentación (16/11):** los gráficos del informe van de **k = −4 a 9**, sin el agrupado k ≤ −5, en **todos** los resultados (la misma regla para todos). El agrupado sí se estima: se reporta en la tabla del anexo y se usa en HonestDiD. Nota sugerida para cada gráfico: *"El coeficiente agrupado k ≤ −5 se estima pero no se muestra; se reporta en el Cuadro A.X."* Archivos: `graficos/*.pdf` (informe, desde k = −4) y `graficos/*_anexo.pdf` (con k ≤ −5).

#### 4.1b ¿Por qué el efecto en empleo es una rampa? (análisis 16/11, a pedido de Micaella)

**Herramienta:** con `tend_lab` (empleo por cohorte y año) se calcula para cada cohorte una diferencia en diferencias **cruda**: (empleo cohorte g − empleo control) en cada año, menos esa misma diferencia en g − 1. No es la regresión (sin covariables ni EF de UV), pero muestra la **trayectoria de cada cohorte por separado**.

| Cohorte (UV) | k = −2 | −1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 2015 (51) | — | 0 | −0,2 | 0,5 | 1,5 | 1,1 | 1,4 | 2,4 | 2,8 | 2,9 | 2,6 |
| 2016 (61) | 0,6 | 0 | 0,4 | 0,9 | 0,7 | 1,5 | 1,1 | 1,3 | 1,7 | 2,1 | 2,4 |
| 2017 (75) | 0,2 | 0 | −0,1 | 0,5 | 0,3 | 0,5 | 1,3 | 2,3 | 2,6 | 2,9 | |
| 2018 (48) | 0,1 | 0 | 0,0 | −0,4 | 0,7 | 1,2 | 2,0 | 1,7 | 1,4 | | |
| 2019 (39) | 0,1 | 0 | 0,4 | 1,8 | 1,3 | 0,2 | 0,3 | 0,2 | | | |

(Cohortes 2020–2024: 4 a 15 UV, muy ruidosas; por ejemplo, 2020 tiene −6 pp en k = −4. No se usan para esto.)

**Qué muestra:**
1. **Cada cohorte grande (2015–2018), por separado, tiene su propia rampa:** ~0 en k = 0, ~0,5–1 en k = 1–2, ~1–2 en k = 4, ~2,5–3 en k = 6–8. La rampa del gráfico **no es** un efecto de que distintas cohortes formen distintos k.
2. **Las rampas ocurren en años calendario distintos:** k = 5–7 es 2020–2022 para la cohorte 2015 y 2022–2024 para la 2017. Así que no es un shock de un año específico (COVID, 2022).
3. **La cohorte 2019 es distinta:** sube rápido (k = 1: +1,8) y luego vuelve a ~0 desde k = 3. Su k = 1 es 2020 (COVID) y su k = 3 en adelante es 2022+. Es una sola cohorte de 39 UV; no se sobreinterpreta.

**Cómo se vería cada explicación en los datos, y qué dicen:**

| Explicación | Qué predice | Qué vemos | Veredicto |
|---|---|---|---|
| **1. El jardín se va llenando** | La **matrícula** también debería subir de a poco | La matrícula salta entera en k = 0 (+2,7) y queda plana en ~3 pp | **No calza** (al menos para niños v60) |
| **2. Acumulación: cada año algunas madres más entran al empleo formal y se quedan** | El empleo es un **stock**: un efecto constante en las **entradas** cada año hace crecer el stock año a año. La rampa debería verse en **las mismas mujeres** | Rampa dentro de cada cohorte y también en la **balanceada** (mismas mujeres) | **Calza** |
| **3. Hijos nacidos después de la apertura** | Las madres de niños que nacen con el jardín abierto lo usan a las edades 1–3. A k = 4, **todos** los niños de 0–3 de la UV nacieron después de la apertura → la rampa debería **estabilizarse en k ≈ 4–5** | Sigue subiendo hasta k = 7 | **Calza en parte** (puede explicar k = 0–4, no el crecimiento posterior) |
| **4. Persistencia: la madre que entra a trabajar sigue trabajando cuando el hijo sale del jardín** | El efecto no cae cuando los hijos de la apertura cumplen 5; puede seguir creciendo | No cae en k = 5–8 | **Calza** (es parte de la 2) |

**Conclusión (cautelosa):** el patrón es más consistente con **acumulación y persistencia** (el jardín facilita que algunas madres entren al empleo formal, y una vez que entran se quedan) que con un jardín que tarda en llenarse. Los nacimientos posteriores a la apertura pueden contribuir en los primeros años. **Ninguna se prueba formalmente con esta extracción.**

**Lo que no podemos ver con estos datos:** si **la misma madre** empieza a buscar trabajo cuando **su** hijo entra al jardín. Las estimaciones no vinculan a cada madre con la matrícula de su hijo.

**Para el paper (RIS):**
- **Entradas y salidas del empleo como resultado:** `entra_empleo` = 1 si trabaja en t y no en t − 1. Si la explicación 2 es correcta, el efecto en entradas es **constante** (no una rampa) desde k = 1.
- **Efecto por edad del hijo menor en la apertura** (exposición): las madres con hijo de 0–2 al abrir deberían reaccionar antes.
- **Efecto según si la madre trabajaba antes de la apertura:** el efecto debería venir de las que **no** trabajaban.
- **Nivel madre-hijo:** empleo de la madre alrededor del año en que su hijo entra al jardín (descriptivo; no causal, porque la matrícula es una decisión).

#### 4.1c Redacción final del empleo para el informe (acordada 16/11)

> **Efecto.** La apertura de un jardín aumenta el empleo formal de las madres de la unidad vecinal de manera gradual. Desde un nivel de 54,8% en el año previo a la apertura, el efecto es de 0,6 puntos porcentuales en promedio durante los primeros cinco años y de 1,6 puntos entre el quinto y el noveno año, lo que equivale a un aumento de 1% y 3%, respectivamente.
>
> **Matiz.** Estas magnitudes corresponden al promedio de todas las madres de la unidad vecinal, de las cuales solo cerca de la mitad tiene un hijo en edad de asistir al jardín. Si el efecto se concentrara en ellas, su magnitud sería aproximadamente el doble.
>
> **Comparación con la matrícula.** El efecto en empleo es menor y más lento que el efecto en matrícula. Mientras la matrícula aumenta 3,1 puntos porcentuales (10%) desde el primer año, el empleo formal de las madres responde de forma progresiva. En una unidad vecinal tratada típica, esto equivale a cerca de cuatro niños adicionales matriculados y a entre una y cuatro madres adicionales con empleo formal, dependiendo de los años transcurridos desde la apertura.

Decisiones de redacción: "aproximadamente el doble" (no "+1,3 pp", porque no es una estimación); "entre una y cuatro madres" (redondeado); no se usa "causa".

### 4.2 Ingreso

#### 4.2a Qué se estima y cómo se ajustó por inflación

- `ingreso_real` (con ceros): ingreso laboral formal promedio de **todas** las madres de la UV (0 si no trabaja). Mezcla dos canales: más madres trabajando y las que trabajan ganando más. Se lee limpio.
- `ingreso_trab` (las que trabajan): promedio entre las madres con empleo formal, ponderado por `n_con_ingreso`. **Tiene un problema de composición:** si el jardín hace entrar al empleo a madres nuevas (con menos experiencia y menos meses), el promedio puede bajar o no moverse aunque nadie gane menos. **No se lee como "efecto en los sueldos".**
- Relación: ingreso con ceros ≈ empleo × ingreso de las que trabajan → se puede descomponer (al final de 4.2).

**Ajuste por inflación (decidido 06/11, explicado 16/11):**
- `ingreso_real = ingreso_anual × factor_IPC / 12` → pesos de 2024 por mes.
- Factores = inflación acumulada desde junio de cada año a junio 2024 (variación a 12 meses de junio, INE): 2014 1,5644 · 2015 1,4985 · 2016 1,4381 · 2017 1,4141 · 2018 1,3796 · 2019 1,3433 · 2020 1,3093 · 2021 1,2613 · 2022 1,1212 · 2023 1,0420 · 2024 1.
- **Junio** = mitad de año → aproxima el nivel de precios promedio del año, porque el ingreso es anual. Chequeo: encadenando diciembre da 56,7% (INE: 56,6%).
- **Por qué importa en este diseño:** la inflación es multiplicativa y los EF de año restan un monto fijo, así que no la deshacen. Además, los k altos caen en 2022–2024 (la mayor inflación). En pesos nominales, un mismo efecto real se vería más grande en k altos → **rampa artificial**. En pesos de 2024, el efecto es comparable entre k.
- **No elimina** el crecimiento real de los salarios (eso lo absorben los EF de año en lo común). No cambia los efectos en %.
- *Texto para el informe:* "Todos los ingresos se expresan en pesos de 2024 por mes. Los ingresos anuales se deflactan con el IPC (variación a 12 meses de junio de cada año, INE), que aproxima el nivel de precios promedio del año, y se dividen por 12."

#### 4.2b Ingreso con ceros: el gráfico

`graficos/lab_ingreso_real.pdf` (miles de $ de 2024 por mes, desde k = −4); `_anexo` con k ≤ −5. N y muestras: igual que el empleo. `media_ctr` = 331.556 (bal: 333.625).

| k | `sa_w` b ($) | ee | p | `sa_w_bal` b ($) | ee | p |
|---|---|---|---|---|---|---|
| ≤ −5 | 4.122 | 6.365 | 0,52 | −531 | 4.813 | 0,91 |
| −4 | −3.768 | 4.070 | 0,36 | −3.081 | 4.297 | 0,47 |
| −3 | −1.928 | 2.766 | 0,49 | −1.718 | 2.713 | 0,53 |
| −2 | −1.616 | 1.758 | 0,36 | 591 | 1.895 | 0,76 |
| 0 | 749 | 1.485 | 0,61 | 2.626 | 1.587 | 0,10 |
| 1 | 3.652 | 2.284 | 0,11 | 4.090 | 2.379 | 0,09 |
| 2 | 4.608 | 2.823 | 0,10 | 6.354 | 3.337 | 0,06 |
| 3 | **10.456** | 3.435 | 0,002 | **11.139** | 3.888 | 0,004 |
| 4 | **16.006** | 4.499 | < 0,001 | **10.763** | 4.311 | 0,013 |
| 5 | **18.522** | 4.656 | < 0,001 | **13.278** | 4.816 | 0,006 |
| 6 | **22.492** | 5.298 | < 0,001 | **15.953** | 5.370 | 0,003 |
| 7 | **21.428** | 6.971 | 0,002 | **14.663** | 7.085 | 0,04 |
| 8 | 11.779 | 9.351 | 0,21 | 2.029 | 9.664 | 0,83 |
| 9 | 6.284 | 15.096 | 0,68 | −762 | 16.559 | 0,96 |

Pruebas: pre conjunta (≤ −5 a −2) p = 0,48 (bal: 0,65); sin el agrupado (−4 a −2) p = 0,77 (bal: 0,50). Promedio k = 0–4: **7.094 (ee 2.210)**; bal: **6.994 (ee 2.582)**. Promedio k = 5–9: 16.101 (ee 6.505); bal: 9.032 (ee 7.108, no significativo).

**Lectura**
1. **Antes de la apertura, plano:** todos los coeficientes previos son chicos frente a su error y ninguno es significativo (p ≥ 0,36). **No hay bulto lejano en el ingreso** (k ≤ −5: +4 mil, p = 0,52; bal: −0,5 mil). Prueba conjunta p = 0,48.
2. **Después: la misma rampa que el empleo.** ~0 en k = 0, +4–5 mil en k = 1–2 (no significativo todavía), significativo desde k = 3 (+10 mil), y +16–22 mil en k = 4–7.
3. **k = 8 y 9: caen y los intervalos explotan** (ee de 9 a 17 mil). Solo los aportan las cohortes 2015–2016, en 2023–2024. **No se puede decir que el efecto baje:** el intervalo de k = 9 va de −23 a +36 mil. Es ruido. (Es el mismo problema que vimos en la revisión general con el EF de mujer.)
4. **Balanceada vs completa:** iguales hasta k = 3; después, la balanceada queda algo **por debajo** (k = 4–7: 11–16 mil vs 16–22 mil). Al revés que en el empleo, donde la balanceada estaba algo arriba. Una posibilidad: en la completa, las madres que entran tarde a las UV tratadas ganan más. Pero las diferencias están dentro de los intervalos. Se discute en la magnitud.

**¿Por qué k = 8 y 9 dejan de ser significativos? (pregunta de Micaella, 16/11)**

*Quiénes están ahí:* k = 8 = cohorte 2015 en 2023 + cohorte 2016 en 2024 (112 UV, 24.442 madres-año). k = 9 = **solo** cohorte 2015 en 2024 (51 UV, 12.193 madres-año). Son madres que viven en esas UV desde hace 8–9 años de jardín: más grandes, y solo ~35% con hijo menor de 5 (2.1c).

*Razón 1: pocas UV → errores estándar grandes.* Los errores se agrupan por UV, así que la información efectiva es el número de UV tratadas, no de madres. Con 51 UV (k = 9) y un resultado muy variable entre UV (el ingreso en pesos), el ee sube a 15 mil (vs 1,5–5 mil en k = 0–5).

*Razón 2: k = 8–9 son la cohorte 2015, que tiene efectos en ingreso más chicos en **todos** los k.* DiD cruda por cohorte (`tend_lab`, ingreso con ceros, miles de $, normalizado en k = −1):

| Cohorte | k = 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|
| 2015 | −5,6 | −3,9 | −4,2 | −6,1 | −3,6 | 1,9 | 13,8 | 19,7 | 13,6 | 10,1 |
| 2016 | −1,9 | 1,5 | −1,0 | 6,9 | 12,5 | 24,7 | 24,8 | 26,3 | 25,5 | |
| 2017 | −2,4 | 0,1 | 6,1 | 12,6 | 17,9 | 28,4 | 28,3 | 30,5 | | |
| 2018 | 5,6 | 2,5 | 10,9 | 26,7 | 49,9 | 46,3 | 48,8 | | | |

- La cohorte 2016 se mantiene en ~25 mil de k = 5 a 8: **no baja**.
- La cohorte 2015 es la más débil: negativa en k = 0–4 y solo +10–20 mil después.
- Entonces, k = 8 (mitad 2015, mitad 2016) y k = 9 (solo 2015) bajan **porque cambia qué cohortes los forman**, no porque el efecto se desvanezca. Es el mismo problema de composición de cohortes por k que revisamos para el empleo (4.1b); allí la rampa sí era real dentro de cada cohorte. Aquí, el "descenso" final no lo es.
- **En empleo, la cohorte 2015 no es más débil** (+2,6 y +2,2 pp en k = 8–9). La diferencia está en el ingreso. Una hipótesis: las madres que entran al empleo en la cohorte 2015 ganan poco. Otra: la cohorte 2015 todavía mezcla jardines que ya existían antes de 2015 (el problema de la fecha por defecto de JUNJI, 01/03/2015, que se corrigió con los paneles de Transparencia). Si quedan jardines antiguos mal fechados, la cohorte 2015 estaría "tratada" desde antes y su efecto se atenuaría. **No verificado.**

*Para el informe:* "Los coeficientes de k = 8 y 9 se identifican solo con las cohortes de 2015 y 2016 y son imprecisos; no se interpretan." Si se quiere más: "su menor magnitud refleja la composición de cohortes y no una caída del efecto."

**Decisión (16/11):** por ahora **no** se aplica la regla de mostrar solo k identificados por ≥ 3 cohortes (k = −4 a 7). Los gráficos quedan de k = −4 a 9. Se puede retomar.

#### 4.2c Ingreso con ceros: magnitud

Nivel (tratadas, `tend_lab`): k = −1 = **300.412** $/mes. Observado k = 0–4 = 338.414; k = 5–9 = 406.256.

| | Años 0–4 | Años 5–9 | (Años 5–7) |
|---|---|---|---|
| Efecto $/mes (`sa_w`) | **+7.094** (ee 2.210) | **+16.101** (ee 6.505) | +20.814 (ee 5.098) |
| Sin jardín → con jardín | ~331 mil → 338 mil | ~390 mil → 406 mil | |
| $/año | +85 mil | +193 mil | +250 mil |
| % del nivel previo (300 mil) | **+2,4%** | **+5,4%** | +6,9% |
| % de las tratadas en 2014 (257 mil) | +2,8% | +6,3% | |
| % de `media_ctr` (332 mil) | +2,1% | +4,9% | |

*En una línea:* el jardín aumenta el ingreso laboral promedio de las madres de la UV, desde 300 mil pesos mensuales antes de la apertura, en 7 mil pesos al mes durante los primeros cinco años (2,4%) y en 16 mil entre los años 5 y 9 (5,4%).

#### Nota: ¿por qué no TWFE estático? (pregunta de Micaella, 16/11)

- TWFE estático: Y = EF UV + EF año + β·D. Con adopción escalonada (2015–2024), usa UV **ya tratadas** como control de las que se tratan después (Goodman-Bacon 2021; de Chaisemartin y D'Haultfœuille 2020; Sun y Abraham 2021; Baker et al., JEL).
- Con efectos que **crecen en el tiempo** (la rampa de empleo e ingreso), las UV ya tratadas siguen subiendo por el jardín y el TWFE lo resta como tendencia → **subestima** el efecto (puede incluso cambiar el signo).
- Sun y Abraham compara cada cohorte solo contra nunca tratadas.
- **"Nuestro β" (versión limpia):** promedio de los coeficientes post (k = 0–9), ponderado por observaciones tratadas en cada k (madres-año o niños-año, de `cohorte_anio`), con ee de la V:

| | Efecto promedio k = 0–9 | ee | (k = 0–7) |
|---|---|---|---|
| Matrícula | **+3,0 pp** | 0,37 | +3,0 |
| Empleo formal | **+0,97 pp** | 0,27 | +0,92 |
| Ingreso con ceros | **+11.315 $/mes** | 2.783 | +11.410 |

- El TWFE real no se puede estimar sin volver al RIS. Para el paper: tabla de robustez TWFE vs SA.
- *Texto para el informe:* "No se utiliza el estimador de diferencias en diferencias con efectos fijos bidireccionales (TWFE), ya que con adopción escalonada y efectos que varían en el tiempo utiliza unidades ya tratadas como controles y puede sesgar el efecto estimado (Goodman-Bacon, 2021; Sun y Abraham, 2021). Se reporta, en cambio, el promedio ponderado de los efectos por período estimados con Sun y Abraham."

---

## TABLA PRINCIPAL: efectos promedio (se va llenando a medida que se revisa cada resultado)

**Criterio (decidido 16/11):** efecto promedio = promedio de los coeficientes post-apertura de Sun y Abraham, **ponderado por las observaciones tratadas en cada k** (madres-año o niños-año de `cohorte_anio`; `n_bal` para la balanceada). Es la agregación estándar (análoga al ATT "simple" de Callaway y Sant'Anna). El ee sale de la V completa. **Reemplaza los promedios simples** usados antes en 4.1 y 4.2c (empleo: casi igual; ingreso años 5–9: 16,1 → 18,8 mil). Nivel base = tratadas en k = −1 (descriptivas de la muestra completa; para la balanceada se usa la misma base).

| Resultado | Nivel previo (k = −1) | Efecto promedio k = 0–9 | ee | % | Años 0–4 | Años 5–9 | Pre-tend. p | N (UV) |
|---|---|---|---|---|---|---|---|---|
| **Matrícula (pp)** | 31,7% | **+3,01*** | 0,37 | +9,5% | +3,06 | +2,91 | 0,81 | 45.788 (4.422) |
| — balanceada | | +3,19*** | 0,42 | +10,1% | +3,19 | — | 0,29 | 43.939 (4.325) |
| **Empleo formal (pp)** | 54,8% | **+0,97*** | 0,27 | +1,8% | +0,61 | +1,57 | 0,15 | 46.427 (4.448) |
| — balanceada | | +1,19*** | 0,31 | +2,2% | +0,86 | +1,81 | 0,18 | 45.425 (4.326) |
| **Ingreso con ceros ($/mes)** | 300.412 | **+11.315*** | 2.783 | +3,8% | +6.978 | +18.751 | 0,48 | 46.427 (4.448) |
| — balanceada | | +8.655*** | 3.164 | +2,9% | +6.782 | +12.143 | 0,65 | 45.425 (4.326) |
| Ingreso de las que trabajan | *pendiente* | | | | | | | |
| Meses trabajados (todas) | *pendiente* | | | | | | | |
| Meses trabajados (las que trabajan) | *pendiente* | | | | | | | |
| Tuvo hijo (fertilidad) | *pendiente* | | | | | | | |
| Nacimientos acumulados | *pendiente* | | | | | | | |
| Es madre | *pendiente* | | | | | | | |

\*** p < 0,01. Pre-tendencias: prueba conjunta k ≤ −5 a −2 = 0 (balanceada de matrícula: solo k = −2). Matrícula balanceada: solo cohortes 2016–2020, k = −2 a 4.

**Frases corregidas con el promedio ponderado:**
- Empleo: sin cambios (+0,6 pp en años 0–4, +1,6 pp en años 5–9).
- Ingreso: *el jardín aumenta el ingreso laboral promedio de las madres de la UV, desde 300 mil pesos mensuales antes de la apertura, en 7 mil pesos al mes durante los primeros cinco años (2,3%) y en 19 mil entre los años 5 y 9 (6,2%); en promedio, 11 mil pesos mensuales (3,8%).*

#### Cuenta: ¿con qué sueldo entraría cada madre nueva? (pregunta de Micaella, 16/11)

Si **todo** el efecto en el ingreso con ceros viniera de madres que empiezan a trabajar (margen extensivo), el sueldo implícito de cada una sería efecto en ingreso / efecto en empleo:

| | Δ ingreso | Δ empleo | Sueldo implícito ($/mes) |
|---|---|---|---|
| Promedio k = 0–9 | 11.315 | 0,97 pp | **~1,17 millones** |
| Años 0–4 | 6.978 | 0,61 pp | ~1,14 millones |
| Años 5–9 | 18.751 | 1,57 pp | ~1,19 millones |

Comparación: una madre que trabaja en UV tratadas gana en promedio **548 mil** en k = −1 (mediana ~350–540 mil según el año: 348 mil en 2014, 541 mil en 2022). El sueldo implícito es **~2 veces el promedio y 2–3 veces la mediana**. Es implausible, porque las madres que recién entran al empleo formal suelen ganar **menos** (menos experiencia, trabajos de entrada, solo parte del año).

**Conclusión:** el aumento del empleo explica **menos de la mitad** del aumento del ingreso (con un sueldo de entrada de ~550 mil, ~45%; con uno menor, todavía menos). **Más de la mitad tiene que venir de las madres que ya trabajaban:** más meses al año, mejores sueldos o un cambio en quiénes trabajan. Esto se mira con `ingreso_trab` y `meses_trab`.

*Cautela:* es el cociente de dos estimaciones con error (el empleo, 0,97 ± 0,53 al 95%). Con el empleo en su límite alto (1,5 pp), el sueldo implícito sigue siendo ~750 mil, sobre el promedio. La conclusión no depende de eso.

#### 4.2d Ingreso de las que trabajan (`ingreso_trab`)

`graficos/lab_ingreso_trab.pdf` (`_anexo` con k ≤ −5). Ponderado por `n_con_ingreso`. N `sa_w` = 45.790 (4.427 UV); `sa_w_bal` = 43.763 (4.235 UV). `media_ctr` = 606.824 (bal: 624.928). Nivel tratadas k = −1 = **548.062** ($/mes, `tend_lab`: ing / emp).

| k | `sa_w` ($) | ee | p | `sa_w_bal` ($) | ee | p |
|---|---|---|---|---|---|---|
| ≤ −5 | 5.598 | 8.892 | 0,53 | −5.418 | 7.709 | 0,48 |
| −4 | 76 | 6.955 | 0,99 | −1.924 | 8.082 | 0,81 |
| −3 | −607 | 4.599 | 0,90 | −3.943 | 4.975 | 0,43 |
| −2 | −2.448 | 3.061 | 0,42 | 1.310 | 3.350 | 0,70 |
| 0 | 583 | 2.469 | 0,81 | 1.857 | 2.977 | 0,53 |
| 1 | 1.681 | 3.288 | 0,61 | 733 | 3.911 | 0,85 |
| 2 | 2.808 | 4.175 | 0,50 | 1.746 | 5.536 | 0,75 |
| 3 | **9.227** | 4.668 | 0,048 | 8.059 | 5.859 | 0,17 |
| 4 | **15.754** | 5.897 | 0,008 | 2.413 | 6.011 | 0,69 |
| 5 | **18.438** | 5.930 | 0,002 | 8.692 | 6.984 | 0,21 |
| 6 | **24.611** | 6.418 | < 0,001 | 13.000 | 7.875 | 0,10 |
| 7 | **19.180** | 8.759 | 0,03 | 8.167 | 9.836 | 0,41 |
| 8 | 13.227 | 13.715 | 0,34 | −6.074 | 15.621 | 0,70 |
| 9 | 13.669 | 21.063 | 0,52 | −2.258 | 23.196 | 0,92 |

Pruebas: pre conjunta p = 0,78 (bal: 0,39). Efecto promedio ponderado (pesos = madres por k; aproximación, porque la ponderación ideal sería madres **con ingreso** por k, ~55% de las madres en cada k):

| | k = 0–9 | Años 0–4 | Años 5–9 |
|---|---|---|---|
| `sa_w` | **+10.888** (ee 3.572; p < 0,01) → +2,0% | +5.880 (ee 2.914) | +19.475 (ee 6.596) |
| `sa_w_bal` | +4.463 (ee 4.606; **no sig.**) → +0,8% | +2.875 (ee 3.737) | +7.418 (ee 7.893) |

**Lectura**
1. **Antes: plano** en ambas (p = 0,78 / 0,39).
2. **Muestra completa:** la misma rampa que el ingreso con ceros. Significativo desde k = 3 y +15–25 mil en k = 4–7. En promedio, **+11 mil (2%)** sobre 548 mil.
3. **Balanceada: mucho más chico y no significativo** (promedio +4,5 mil, ee 4,6 mil). Ningún coeficiente post es significativo al 5%.
4. **Esta es la diferencia más grande entre completa y balanceada que hemos visto.** En empleo, la balanceada daba igual o más; en ingreso con ceros, algo menos; aquí, menos de la mitad y no significativo. Como la balanceada son **las mismas mujeres** todos los años, sugiere que buena parte del aumento en la completa viene de **quiénes** son las madres que trabajan en las UV tratadas (madres que entran a la muestra después) y no de que **las mismas** madres ganen más. *(Matizado 16/11: el IC de la balanceada [−4,6; +13,5] mil incluye el efecto de la completa, así que la diferencia no es estadísticamente clara. Ver la interpretación corregida más abajo.)*
5. **Recordar la advertencia de composición** (4.2a): aun en la balanceada, el grupo de "las que trabajan" cambia cuando el jardín hace entrar a madres nuevas al empleo. No se lee como efecto en sueldos.
6. Se completa con los meses trabajados y la descomposición.

**Decisión de presentación (16/11): dónde va la balanceada.**
- **Gráficos principales:** solo la muestra completa (`graficos/pe_matricula`, `lab_empleo`, `lab_ingreso_real`, `lab_ingreso_trab`, desde k = −4).
- **Anexo:** gráficos con las dos muestras y con k ≤ −5 (`*_anexo`).
- **Tabla principal:** las dos (la balanceada como fila de robustez).
- **Texto:** párrafo de robustez: *"Para descartar que los resultados reflejen cambios en la composición de las madres que residen en cada unidad vecinal, se repiten las estimaciones con el panel balanceado de madres observadas los once años. Los efectos en matrícula y empleo son prácticamente idénticos. El efecto en el ingreso de las madres que trabajan es menor y no significativo en este panel, lo que sugiere que parte del aumento observado en la muestra completa se explica por la composición de las madres empleadas y no por mayores ingresos de las mismas madres."*
- Por qué: la balanceada responde a la pregunta de composición (la pidieron los asesores el 29/10), pero es el 30% más estable y cada vez menos expuesto (23% con hijo < 5 en 2024). Es robustez, no la estimación principal.

**Ingreso de las que trabajan: cómo se dice (corregido 16/11, a pedido de Micaella: partir por el efecto)**
> El ingreso promedio de las madres que trabajan aumenta en 11 mil pesos mensuales después de la apertura, un 2% respecto de los 548 mil previos. Este efecto también es gradual: se hace significativo desde el tercer año y alcanza entre 15 y 25 mil pesos entre el cuarto y el séptimo. Dado que el jardín también aumenta el número de madres que trabajan, este promedio refleja tanto mayores ingresos como cambios en quiénes trabajan. En el panel balanceado, el efecto es positivo pero menor y no significativo.

*Interpretación (corregida):* el efecto en la muestra completa **se sostiene**. La balanceada da +4,5 mil con un IC 95% de [−4,6; +13,5] mil, que **incluye** el +10,9 mil de la completa: no se puede decir que sean distintos. La balanceada es otro grupo (30% más estable, mayor, menos expuesto) y menos precisa (ee 4,6 mil vs 3,6 mil). **No decir "no robusto"**, sino "en el panel balanceado el efecto es menor y no significativo". Lo que sí hay que mantener: el promedio de las que trabajan mezcla ingresos y composición de quiénes trabajan.

### 4.3 Meses trabajados

Definición: `meses_todas` = máx(meses con renta, meses cotizados), tope 12, **0 si no trabaja** (todas las madres). `meses_trab` = lo mismo, **solo las que trabajan** (ponderado por `n_con_ingreso`). Gráficos: `graficos/lab_meses_todas.pdf`, `lab_meses_trab.pdf` (+ `_anexo`). Nivel de tratadas (`desc_lab / por_anio`, trat = 1): `meses_todas` ≈ 4,7–5,0 entre 2014 y 2019 (~4,8 de referencia); `meses_trab` ≈ 8,4–9,2 (~9; mediana 11–12).

**Meses, todas las madres (`meses_todas`)**

| k | ≤ −5 | −4 | −3 | −2 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `sa_w` | 0,12 | −0,01 | −0,02 | −0,02 | 0,03 | **0,07** | **0,06** | **0,10** | **0,12** | **0,14** | **0,17** | **0,23** | **0,14** | 0,11 |
| `sa_w_bal` | **0,16** | 0,03 | −0,01 | 0,02 | 0,03 | **0,06** | 0,06 | **0,11** | **0,13** | **0,14** | **0,16** | **0,22** | **0,14** | 0,15 |

(negrita: p < 0,05). Pre conjunta: p = 0,12 (bal: 0,17); sin agrupado: p = 0,71 (bal: 0,54).

| | Promedio k = 0–9 | Años 0–4 | Años 5–9 |
|---|---|---|---|
| `sa_w` | **+0,107 meses** (ee 0,027) → +2,2% | +0,074 | +0,165 |
| `sa_w_bal` | **+0,106** (ee 0,031) | +0,076 | +0,164 |

**Meses, las que trabajan (`meses_trab`)**

| | Promedio k = 0–9 | Años 0–4 | Años 5–9 | Pre p |
|---|---|---|---|---|
| `sa_w` | +0,041 (ee 0,025; p = 0,10) | +0,032 | +0,055 | 0,14 |
| `sa_w_bal` | +0,003 (ee 0,032; p = 0,93) | −0,007 | +0,020 | 0,36 |

Ningún coeficiente post de `meses_trab` es significativo al 5%, en ninguna de las dos muestras.

**Lectura**
1. **Meses (todas): efecto claro, gradual y casi idéntico en las dos muestras.** En promedio, +0,11 meses al año por madre (~3 días), +0,07 en los primeros cinco años y +0,17 después. Mismo patrón de rampa que el empleo. El agrupado k ≤ −5 de la balanceada es positivo (0,16, p = 0,04), igual que en el empleo (mismo bulto lejano).
2. **Meses (las que trabajan): prácticamente cero.** +0,04 meses (~1 día al año), no significativo, y 0 en la balanceada. **Las madres que trabajan no trabajan más meses por el jardín.** Era esperable: la mediana ya es 12 meses (2.2b), así que hay poco espacio.
3. **Entonces, el aumento en meses viene casi todo de que más madres trabajan:** `meses_todas` ≈ empleo × `meses_trab` → 0,97 pp × ~9 meses ≈ **0,09 de los 0,11 meses (~80%)**.
4. **Implicancia para el ingreso:** el aumento del ingreso de las que trabajan (4.2d, +11 mil en la completa) **no viene de más meses trabajados**. Si es real, viene de mayores ingresos por mes (sueldos u horas, que no observamos) o de cambios en quiénes trabajan.

**Meses (todas): cómo se dice (16/11)**
> La apertura de un jardín aumenta los meses trabajados en el año por las madres de la unidad vecinal. El efecto es gradual, con el mismo patrón que el empleo: no hay diferencias antes de la apertura, y a partir del primer año los meses trabajados aumentan de forma sostenida. En promedio, las madres trabajan 0,11 meses más al año (cerca de tres días), un 2% más respecto de los 4,8 meses previos. El efecto es de 0,07 meses en los primeros cinco años y de 0,17 entre el quinto y el noveno año, y es idéntico en el panel balanceado.
>
> Dado que esta medida asigna cero meses a las madres que no trabajan, su aumento refleja principalmente la entrada de madres al empleo formal.

Nota: "4,8 meses" es aproximado (promedio de tratadas 2014–2019 en `por_anio`, entre 4,7 y 5,0). No hay nivel exacto en k = −1 para meses, porque `tend_lab` no trae meses.

**Meses (todas), en palabras simples (para mí):**
- Cuando abre un jardín, las madres de la UV trabajan un poquito más de tiempo al año. No de golpe: el primer año no se nota y después sube año a año, igual que el empleo.
- Cuánto: ~3 días más al año por madre en promedio (+0,11 meses; +2% sobre ~4,8 meses). Primeros años ~2 días, después ~5.
- Por qué es poco: es un promedio sobre todas las madres. La mayoría no cambia. El efecto viene de unas pocas que empiezan a trabajar: si entra 1 de cada 100 y trabaja ~9 meses, son 0,09 meses por madre, casi todo el efecto.
- Qué me dice: lo mismo que el empleo, visto de otra forma. Más madres trabajando, no las mismas trabajando más meses.
- ¿Confiable? Sí: plano antes de la apertura e idéntico en la balanceada.

**Meses de las que trabajan, en palabras simples (para mí):**
- Las madres que ya trabajaban **no trabajan más meses** por tener un jardín cerca. No es significativo en ningún año, y si miro a las mismas madres los 11 años, da cero.
- Tiene sentido: la mayoría ya trabaja los 12 meses, no tienen cómo trabajar más.
- Pero ojo: todos los puntos después de la apertura son positivos, aunque chicos. Así que **puede que algunas de las que ya trabajaban sí trabajen un poquito más**. No lo puedo afirmar, pero tampoco descartar.
- ¿Cuánto podría ser? De los ~3 días más al año que trabaja en promedio cada madre, **unos 2,5 días (80%) vienen de madres que empiezan a trabajar** y, como mucho, **medio día (20%) de las que ya trabajaban**.
- Hay algo que me hace pensar que esa parte chica podría ser real: las madres que recién entran a trabajar seguramente trabajan pocos meses el primer año, y eso debería **bajar** el promedio de las que trabajan. Si aun así sube un poco, puede que las antiguas estén trabajando algo más.
- **En una frase:** casi todo el aumento de meses viene de madres que empiezan a trabajar; puede haber un aporte chico de las que ya trabajaban, pero no es claro.

*(Cuentas: empleo +0,97 pp × 9,1 meses = 0,088; 55% que trabaja × +0,041 meses = 0,023; total 0,111 ≈ efecto de 0,107. Promedio de meses de las que trabajan: +0,041, IC −0,008 a +0,090, p = 0,10; balanceada 0,00.)*

**Entradas al RSH en 2020 por el IFE (idea de Micaella, 16/11)**
- Idea: muchas mujeres se inscribieron en el RSH en 2020 para recibir el IFE. Solían ser mujeres que ya trabajaban pero tenían problemas de ingreso. Al recuperarse, podrían subir el empleo y el ingreso de las cohortes donde entran.
- Además, como la clasificación v60 se hace en el primer año, si entraron en 2020 con el ingreso caído, quedan como v60 para siempre aunque después se recuperen.
- **¿Afecta la comparación?** Solo si entraron más a UV tratadas que a control. % tratadas entre las que entran: 2020 = **14,5%**, vs 13,9% en 2014 (2017–2022: 14,6–15,9%). Es parecido, así que les pasa casi igual a los dos grupos y se cancela.
- **Prueba más fuerte:** la balanceada **no las incluye** (exige estar desde 2014) y el empleo da igual o más (+1,2 vs +1,0 pp). Así que no son ellas las que generan el efecto en empleo.
- **Donde sí puede importar: EF de mujer (`sa_indm`, bloque 4.4).** Ahí las tratadas solo entran antes de la apertura, y las control en cualquier año. Las mujeres del IFE de 2020 entran casi solo al grupo control. Si se recuperan, suben el empleo de las control → **bajarían** el efecto estimado en `sa_indm`. Revisar al ver ese bloque (la balanceada `sa_indm_bal` no tiene este problema).

### 4.4 Descomposición del ingreso (de dónde salen los +11 mil)

**Idea:** ingreso con ceros = (% que trabaja) × (ingreso de las que trabajan). Si sube, es porque (a) más madres trabajan, o (b) las que trabajan ganan más (o cambia quiénes trabajan). Cuenta: Δingreso ≈ Δempleo × ingreso previo de las que trabajan + empleo previo × Δingreso de las que trabajan. Niveles previos (tratadas, k = −1): empleo 54,8%; ingreso de las que trabajan 548 mil.

| | Más madres trabajan | Las que trabajan ganan más | Suma | Efecto estimado |
|---|---|---|---|---|
| Completa, promedio | 0,97% × 548 mil = **5,3 mil (47%)** | 54,8% × 10,9 mil = **6,0 mil (53%)** | 11,4 mil | 11,3 mil |
| Completa, años 0–4 | 3,3 mil (51%) | 3,2 mil (49%) | 6,6 mil | 7,0 mil |
| Completa, años 5–9 | 8,6 mil (45%) | 10,7 mil (55%) | 19,3 mil | 18,8 mil |
| Balanceada, promedio | 1,19% × 548 mil = **6,5 mil (73%)** | 54,8% × 4,5 mil = **2,4 mil (27%)** | 9,0 mil | 8,7 mil |

(Falta un término de interacción, Δempleo × Δingreso, que es ~0,1 mil y se ignora. Las sumas calzan con el efecto estimado.)

**En palabras simples (para mí):**
- En la muestra completa, el aumento del ingreso **se reparte mitad y mitad**: la mitad porque más madres trabajan y la mitad porque las que trabajan tienen más ingreso.
- Siguiendo a las mismas madres (balanceada), **3/4 viene de que más madres trabajan** y solo 1/4 de que ganen más.
- La parte "ganan más" **no es más meses** (eso dio ~0, sección 4.3). Si es real, es más sueldo por mes (o más horas, que no vemos), o cambios en quiénes trabajan.
- **En una frase:** el jardín sube el ingreso de las madres sobre todo porque más madres trabajan; puede haber además algo de mayores ingresos entre las que trabajan, pero esa parte es menos segura.

**¿Está 100% bien la descomposición? (pregunta de Micaella, 16/11)** La cuenta sí; el reparto exacto no.
- Fórmula exacta (álgebra): Δ(E·W) = ΔE·W₀ + E₀·ΔW + ΔE·ΔW. El tercer término ≈ 0,1 mil, se ignora.
- No es 100% exacta porque: (1) se aplica a **efectos estimados** en regresiones separadas con pesos distintos (`n_mujeres` vs `n_con_ingreso`), no a promedios. Chequeo: las partes suman 11,4 mil vs 11,3 mil estimado. (2) **Depende de la base:** con niveles previos (548 mil) "más madres trabajan" = 47%; con niveles posteriores (~620 mil) ≈ 53%. (3) Cada parte tiene su error (empleo: IC 0,4–1,5%; ingreso de las que trabajan: IC 4–18 mil).
- **Lo que se puede decir:** "más o menos mitad y mitad" en la completa; "la mayor parte viene de más madres trabajando" en la balanceada. No decir "exactamente 47%".

**La tincada de las horas (16/11):**
- Si las que trabajan ganan más pero **no** trabajan más meses, una explicación posible es que trabajen **más horas** (por ejemplo, de media jornada a jornada completa, porque el jardín cubre el horario).
- **Ojo, ya lo miramos una vez:** en la extracción del 06/10 (`RIS/20261006/06_horas.do`, `coefs_horas.csv`) se estimaron las horas semanales autoreportadas en la ficha RSH: **sin efecto** (−0,3 h sin ponderar, +0,1 h ponderado, p = 0,18). Esa vez se concluyó: "el jardín cambia si las madres trabajan, no cuánto".
- Pero esa variable es débil: autoreportada, incluye trabajo informal, la ficha no se actualiza todos los años (las respuestas se repiten) y era la muestra antigua. Después se descartó.
- **Decisión (Micaella, 16/11): la variable de horas del RSH no sirve.** No se usa ni se menciona como evidencia.
- **En simple:** no hay evidencia de que suban las horas, pero tampoco se puede descartar. La subida del ingreso de las que trabajan puede ser más sueldo por mes, más horas o cambio en quiénes trabajan. No lo sabemos.

### 4.5 Efecto fijo de mujer, laboral (robustez)

**Decisión (Micaella, 16/11):** en lo laboral, los EF de mujer van como **robustez**, no como resultado principal.

Qué mide: cada madre queda asignada a su UV de origen (fija) y se compara consigo misma antes y después de la apertura, contra las madres de UV control. Elimina características fijas de la madre y la llegada o salida de madres de la UV. Es efecto de intención de tratar (≈40% vive fuera de su UV fija en k altos) y tiene regla de entrada asimétrica (las del IFE 2020 entran casi solo al control). La balanceada (`sa_indm_bal`) no tiene la asimetría. N = 5,6 millones de mujer-años (bal: 3,9 millones).

Promedios ponderados post (k = 0–9; pesos = mujeres tratadas por k de `desc_indm_lab`):

| Resultado | `sa_indm` | p | `sa_indm_bal` | p | Nivel UV (`sa_w`) | EF mujer / UV |
|---|---|---|---|---|---|---|
| **Empleo (pp)** | **+0,51** (ee 0,26) | 0,056 | **+0,66** (ee 0,27) | 0,016 | +0,97 | ~0,5–0,7 |
| Años 0–4 / 5–9 | +0,29 / **+0,94** | | +0,34 / **+1,27** | | +0,61 / +1,57 | |
| Ingreso con ceros ($) | +1.285 (ee 2.215) | 0,56 | +1.866 (ee 2.317) | 0,42 | +11.315 | ~0,1–0,2 |
| Ingreso de las que trabajan ($) | +977 (ee 3.219) | 0,76 | +624 (ee 3.672) | 0,87 | +10.888 | ~0,1 |
| Meses (todas) | +0,038 (ee 0,027) | 0,15 | +0,049 (ee 0,028) | 0,09 | +0,107 | ~0,4 |
| Meses (las que trabajan) | −0,003 | 0,90 | −0,005 | 0,88 | +0,041 | 0 |

Pre-tendencias (k = −4 a −2): empleo p = 0,97 (bal 0,93); ingreso con ceros 0,99 (0,80); meses todas 0,66 (0,49). El agrupado k ≤ −5 vuelve a ser positivo en empleo (+1,4 pp): el mismo bulto lejano. Coeficientes de empleo `sa_indm`: k = 0: 0,07 · 1: 0,33 · 2: 0,35 · 3: 0,23 · 4: 0,51 · 5: 0,61 · 6: 0,82 · 7: 1,45 · 8: 1,37 · 9: 0,86 → **la misma rampa**.

Ingreso con ceros por k (`sa_indm`): k = 0–4 entre +1,4 y +4,0 mil; k = 5–7 entre +0,4 y +2,0 mil; **k = 8: −10,8 mil; k = 9: −28,7 mil** (el eje de −60 mil del 13/11: solo cohortes 2015–2016, ee 7–10 mil).

**En palabras simples (para mí):**
- **Empleo:** siguiendo a la misma madre, el jardín también le sube el empleo, con la misma rampa. El efecto es **más o menos la mitad** del de nivel UV (+0,5 pp; +0,66 en la balanceada, significativo). Es lo esperable: ~40% de las madres ya no vive en su UV en los k altos, y las control incluyen mujeres que entran tarde y se recuperan (IFE). **El efecto en empleo se sostiene.**
- **Ingreso:** siguiendo a la misma madre, el ingreso **no sube de forma significativa** (+1,3 mil, ~1/10 del efecto UV). Esto es mucho menos de lo que explicaría la atenuación sola (que daría ~la mitad). Así que parte del +11 mil a nivel UV probablemente viene de **cambios en quiénes viven o trabajan en la UV**, no solo de que las mismas madres ganen más. Calza con lo que vimos en la balanceada a nivel UV (4.2d).
- **Meses:** +0,04, ~1/3 del efecto UV y no significativo (balanceada p = 0,09). Mismo signo.
- **k = 8–9 del ingreso:** muy negativos e imprecisos, igual que a nivel UV (cohorte 2015). No se interpretan.
- **En una frase:** con EF de mujer, el efecto en **empleo se confirma** (más chico, como se espera). El efecto en **ingreso no se confirma**: sugiere que parte del aumento del ingreso a nivel UV es composición.

#### 4.5b ¿Qué tan preocupante es lo del ingreso con EF de mujer? (16/11)

Gráficos: `graficos/comp_uv_indm_empleo.pdf` y `comp_uv_indm_ingreso.pdf` (nivel UV vs EF mujer vs EF mujer balanceada).

**Empleo:** las tres muestran la **misma rampa**. El EF de mujer queda algo más abajo, pero los intervalos se traslapan en todos los k. **Sin problema.**

**Ingreso con ceros:**
- **k = 0 a 2: las tres dan lo mismo** (+2 a +5 mil).
- **Desde k = 3 se separan:** nivel UV sigue subiendo (+16–22 mil en k = 4–7), mientras EF de mujer se queda en +0–5 mil. En k = 6 los intervalos ya no se traslapan (UV [12; 33] mil vs EF [−6; 10] mil). **La diferencia es real**, no solo ruido.
- **k = 8–9 en EF de mujer: muy negativos y significativos** (−11 y −29 mil). Es la cohorte 2015 sola. Es el mismo problema del eje de −60 mil (13/11). Pendiente: posible problema de la cohorte 2015 (¿jardines mal fechados?).

**¿Por qué se separan desde k = 3? Posibles razones, de más a menos probable:**
1. **Cambia quiénes viven en las UV tratadas (mudanzas selectivas):** si llegan (o se quedan) madres que ganan más, el ingreso **de la UV** sube, pero el de **cada madre** no. Nivel UV lo cuenta; EF de mujer no. → Se mira con `sa_mov` (bloque 6).
2. **Atenuación por mudanzas (ITT):** con 34–47% fuera de su UV fija en k altos, el EF de mujer debería dar ~la mitad. Explica una parte, no toda (da ~1/10).
3. **Regla de entrada asimétrica (IFE 2020 en el control):** bajaría el EF. Pero la balanceada, que no tiene este problema, también queda plana. No es la razón principal.

**Lo que calza (y tranquiliza):** si **solo** el empleo subiera y las madres nuevas ganaran algo menos que el promedio, el ingreso por EF de mujer debería subir ~5–7 mil en k = 5–7 (empleo +0,9–1,2 pp × 548 mil). Observado: +1,3 mil (bal: +3,7 mil). Es del mismo orden, algo menor. O sea, **el EF de mujer es coherente con "el ingreso sube solo porque más madres trabajan, y las que entran ganan menos que el promedio"**. Lo que el EF **no** confirma es la parte extra de "las que trabajan ganan más" (la mitad del efecto UV, 4.4), y eso también lo sugerían la balanceada UV (4.2d) y la descomposición.

**En palabras simples (para mí):**
- El efecto en **empleo** está firme en todas las versiones.
- El efecto en **ingreso** a nivel UV (+11 mil) tiene dos partes: la de "más madres trabajan" (firme, se ve también siguiendo a cada madre) y la de "las que trabajan ganan más" (no se ve siguiendo a cada madre; probablemente es cambio en quiénes viven o trabajan en la UV).
- **Cómo contarlo:** el jardín sube el ingreso de las madres **porque más madres trabajan**. No tengo evidencia sólida de que suban los sueldos de las que ya trabajaban.

---

## 5. Fertilidad

Muestra: mujeres v60 de 18–35 en 2014 (tengan o no hijos). UV-año, Sun y Abraham, ponderado por mujeres, EF de UV y año. N `sa_w` = 46.590 (4.460 UV); bal = 45.702 (4.341 UV).

### 5.1 Tuvo hijo ese año (`tuvo_hijo`)

Gráfico: `graficos/fert_tuvo_hijo.pdf` (`_anexo`: dos muestras y k ≤ −5). Nivel tratadas k = −1 = **7,0%** (baja a 4,7% en k = 5, por la edad). `media_ctr` = 5,9%.

| k | −4 | −3 | −2 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `sa_w` (pp) | 0,24 | −0,04 | −0,11 | 0,01 | −0,09 | −0,13 | −0,09 | −0,06 | −0,09 | **−0,35** | −0,24 | **−0,69** | −0,56 |
| `sa_w_bal` (pp) | **0,56** | 0,03 | 0,01 | −0,11 | −0,05 | −0,06 | −0,14 | −0,16 | −0,04 | **−0,45** | −0,11 | −0,43 | −0,02 |

Pre (−4 a −2): p = 0,20 (bal: 0,22). Promedios ponderados:

| | k = 0–9 | Años 0–4 | Años 5–9 |
|---|---|---|---|
| `sa_w` | −0,15 pp (ee 0,12; p = 0,19) → −2% | −0,07 (p = 0,52) | **−0,29 (p = 0,045)** → −4% |
| `sa_w_bal` | −0,14 pp (p = 0,31) | −0,10 (p = 0,45) | −0,22 (p = 0,20) |

**En palabras simples (para mí):**
- **Antes de la apertura:** sin diferencias.
- **Primeros cinco años: nada.** Los puntos están en cero o muy levemente bajo cero, ninguno significativo.
- **Después (años 5–9): tiende a bajar un poco.** −0,3 pp, o sea, de cada 1.000 mujeres, unas 3 hijos menos al año, sobre ~70 que tenían hijo antes. En la completa es significativo justo (p = 0,045); en la balanceada no.
- Pero ojo: son pocos puntos significativos (k = 6 y 8) entre muchos, y en k altos solo quedan las cohortes 2015–2016. **No es un resultado fuerte.**
- **En una frase:** el jardín no cambia la probabilidad de tener un hijo en los primeros años; después hay una leve tendencia a la baja, pero es débil.

**Ojo con cómo se lee esta variable (Micaella, 16/11):** `tuvo_hijo` es si tuvo un hijo **ese año**. Por eso:
1. Cada punto es un solo año, no el total de hijos. Para el total hay que **sumar** los años → `nac_acum`.
2. No distingue **menos hijos** de **hijos en otro momento** (adelantar o postergar). Una mujer que posterga cambia dos años en sentidos opuestos y termina con los mismos hijos.
3. Los años no son independientes: tener un hijo un año baja la probabilidad de tener otro al año siguiente (espaciamiento).
- **En simple:** `tuvo_hijo` sirve para ver **en qué momento** cambian los nacimientos. Para saber si **cambia el número de hijos**, se mira `nac_acum`. El promedio de −0,15 pp por año sumado en 10 años daría ~−1,5 hijos por cada 100 mujeres.

### 5.2 Nacimientos acumulados (`nac_acum`): NO sirve como resultado principal (16/11)

Definición (`09_merge_muestra_v60.do` l. 218): `nac_acum = sum(tuvo_hijo)` por mujer desde su primer año. Para una misma mujer, nac_acum(k) − nac_acum(−1) = suma de `tuvo_hijo` de 0 a k. **Por eso, en teoría, el efecto en `nac_acum` debería ser la suma de los efectos en `tuvo_hijo`. No lo es:**

| k = 9 | `nac_acum` (por 100 mujeres) | Suma de `tuvo_hijo` k = 0–9 |
|---|---|---|
| Nivel UV | **+2,85** | **−2,29** |
| Nivel UV, balanceada | +2,60 | −1,58 |
| EF mujer | +2,44 | −1,53 |
| EF mujer, balanceada | +1,95 | −2,61 |

Pre-tendencias de `nac_acum` con EF de mujer: k = −5: +1,65 (ee 0,35, **t ≈ 4,7**); −4: +0,75; −3: +0,34. Muy fuertes. Las de `tuvo_hijo` están limpias.

**Por qué (en palabras simples):**
- `tuvo_hijo` compara **cambios** en la tasa de nacimientos: si las tratadas tienen siempre un poco más (o menos) hijos al año que las control, eso se cancela.
- `nac_acum` **suma**: esa diferencia de nivel se acumula año a año y aparece como **tendencia**, aunque el jardín no haga nada. Para que `nac_acum` funcione, tratadas y control tendrían que tener **la misma tasa de nacimientos** (no solo la misma tendencia), un supuesto mucho más fuerte.
- Técnicamente: suma de efectos en el flujo = efecto en el acumulado − (k + 1) × (diferencia de nivel en el flujo en k = −1). Una diferencia de ~0,5 pp al año explica la brecha de ~5 por 100 en k = 9.
- A nivel UV, además, `nac_acum` es un **stock** que cada mujer trae: si se mudan a UV tratadas mujeres con más hijos desde 2014, sube sin que nazca nadie.

**Decisión:** el resultado principal de fertilidad es **`tuvo_hijo` y su suma acumulada**. `nac_acum` va al anexo con esta explicación, o no se muestra. **Corrige lo dicho antes** (que `nac_acum` iba como principal).

**Efecto acumulado = suma de los efectos de `tuvo_hijo` (ee con la V):**

| | Hasta k = 4 | Hasta k = 7 | Hasta k = 9 |
|---|---|---|---|
| Nivel UV | −0,36 por 100 (ee 0,56) | −1,04 (0,95) | −2,29 (1,27; p = 0,07) |
| Nivel UV, balanceada | −0,53 (0,68) | −1,12 (1,11) | −1,58 (1,50) |
| EF mujer | −0,98 (0,54; p = 0,07) | −1,06 (0,94) | −1,53 (1,27) |
| EF mujer, balanceada | −0,79 (0,63) | −1,64 (1,05) | −2,61 (1,40; p = 0,06) |

Ojo: la suma hasta k = 9 mezcla cohortes (k = 8–9 son solo 2015–2016).

**En palabras simples (para mí):** el jardín **no cambia el número de hijos** de forma clara. Todas las versiones dan una baja chica (1 a 2,5 hijos menos por cada 100 mujeres en 5–10 años), pero ninguna es significativa al 5%. Si hace algo, es reducir un poquito la fertilidad, y no lo podemos distinguir de cero.

**`nac_acum` vs `tuvo_hijo`, en palabras simples (para mí, 16/11):**
- **El resultado principal de fertilidad es `tuvo_hijo`** (si tuvo un hijo ese año). Para hablar de "cuántos hijos en total", **sumo los efectos de `tuvo_hijo`** año a año.
- **`nac_acum` no lo uso** (o solo en el anexo). ¿Por qué? Porque va sumando. Si las UV tratadas tienen siempre un poquito más (o menos) nacimientos que las control, aunque el jardín no haga nada, esa pequeña diferencia se suma cada año y en el gráfico parece una tendencia o un efecto que no existe. `tuvo_hijo` no tiene ese problema, porque compara cambios año a año.
- **Prueba:** las dos deberían dar lo mismo, y dan cosas opuestas (`nac_acum` sube; la suma de `tuvo_hijo` baja). Además, `nac_acum` muestra diferencias antes de la apertura y `tuvo_hijo` no.
- **Qué dice la fertilidad:** el jardín no cambia claramente el número de hijos. Hay una baja chica (1 a 2 hijos menos por cada 100 mujeres en 5–10 años), pero no es significativa.
- Gráficos: `graficos/ejemplo_nac_acum.png` (ejemplo inventado) y `graficos/real_nac_acum_vs_suma.png` (nuestros datos).

### 5.3 `tuvo_hijo`: resultado principal de fertilidad (resumen completo, 16/11)

**Qué mide:** % de mujeres de la UV que tuvo un hijo **ese año**. Muestra: mujeres v60 de 18–35 en 2014, tengan o no hijos. Pregunta: ¿el jardín cambia la probabilidad de tener un hijo? Puede ir hacia arriba (cuidado más barato) o hacia abajo (las madres trabajan más y un hijo les cuesta más).

**Qué compara:** cuánto cambió el % con hijo en las UV tratadas desde k = −1, contra lo que cambió en las control. Para el total de hijos se suman los efectos año a año.

**Nivel previo:** en k = −1, el **7,0%** de las mujeres de UV tratadas tuvo un hijo ese año (70 de cada 1.000). Baja con la edad (4,7% en k = 5).

**Resultados (efecto promedio ponderado, pp):**

| | Promedio k = 0–9 | Años 0–4 | Años 5–9 | Pre (−4 a −2) p |
|---|---|---|---|---|
| **Nivel UV (principal)** | **−0,15** (ee 0,12; p = 0,19) | −0,07 (p = 0,52) | −0,29 (p = 0,045) | 0,20 |
| Nivel UV, balanceada | −0,14 (p = 0,31) | −0,10 | −0,22 | 0,22 |
| EF mujer | −0,15 (p = 0,18) | −0,20 (p = 0,06) | −0,06 | **0,01** |
| EF mujer, balanceada | −0,21 (p = 0,11) | −0,15 | −0,32 (p = 0,047) | **0,01** |

**Total de hijos (suma de efectos):** a los 5 años, −0,4 hijos por cada 100 mujeres (n.s.); a los 10 años, −2,3 por 100 (p = 0,07). Con EF mujer: −1,0 y −1,5 (n.s.).

**Magnitud:** −0,15 pp sobre 7,0% = **−2%**. En simple: de cada 1.000 mujeres, ~1,5 hijos menos al año, sobre ~70.

**En palabras simples (para mí):**
- **El jardín no cambia claramente la probabilidad de tener un hijo.** Las cuatro versiones dan casi el mismo número (−0,15 a −0,21 pp), siempre negativo y chico, y en promedio ninguna es significativa.
- Que las cuatro coincidan en el signo y el tamaño sugiere que, si hay algo, es una **baja muy chica** (~2%). Pero no la puedo separar de cero.
- En los años 5–9 la baja es algo mayor y justo significativa en dos versiones (p ≈ 0,045). Pero son pocas cohortes y es frágil.
- **Ojo con el EF de mujer:** tiene diferencias antes de la apertura (p = 0,01, por k = −4 = +0,38 pp). En esa versión las pre-tendencias no están limpias. La principal (nivel UV) sí está limpia (p = 0,20).
- **En una frase:** el jardín no tiene un efecto claro en la fertilidad; si algo, la reduce muy levemente (alrededor de 2%), lo que es coherente con que las madres trabajen más.

### 5.4 `es_madre`: mismo problema que `nac_acum` (16/11)

`es_madre` = 1 si tiene al menos un hijo. **Acumula** (una vez madre, siempre madre), igual que `nac_acum`.

| | k = −5 | −4 | −3 | −2 | k = 5–9 (aprox.) | Pre (−4 a −2) p |
|---|---|---|---|---|---|---|
| Nivel UV | −0,01 | −0,36 | −0,13 | −0,15 | **+0,3 a +0,5** (n.s.) | 0,57 |
| Nivel UV, bal | −0,02 | −0,10 | 0,11 | −0,02 | +0,1 a +0,6 (n.s.) | 0,62 |
| EF mujer | **+0,48** (t 2,6) | +0,23 | **+0,21** (t 2,3) | +0,04 | **−0,3 a −0,9** (k 6–7 t ≈ −2,3) | 0,12 |
| EF mujer, bal | **+0,63** (t 3,3) | **+0,26** (t 2,0) | **+0,23** (t 2,1) | +0,05 | −0,1 a −0,3 (n.s.) | 0,11 |

**En palabras simples (para mí):**
- Mismos síntomas que `nac_acum`: nivel UV y EF de mujer dan **signos opuestos** después, y en EF de mujer los puntos forman **una línea continua que baja** desde antes de la apertura y sigue igual después. Es el patrón de una diferencia de nivel que se acumula (ver ejemplo inventado).
- **`es_madre` no se usa como resultado principal** (anexo o fuera).
- Para el **primer hijo** se usa `tuvo_hijo` en las mujeres **sin hijos antes de 2014** (`sa_w_h0`): para ellas, el primer nacimiento desde 2014 es su primer hijo, y es un flujo (no acumula).

**Prueba de composición (buena noticia):** `hijos_pre2014` (hijos antes de 2014) no se mueve: ni antes (p = 0,85) ni después (todos n.s.). Si llegaran a las UV tratadas mujeres con más o menos hijos, se movería. → La composición de mujeres por hijos previos no cambia con el jardín.

### 5.5 `tuvo_hijo` según hijos antes de 2014 (h0 / h1 / h2)

Gráfico: `graficos/fert_tuvo_hijo_por_hijos.pdf`. Nivel UV, cada grupo estimado por separado.

| Grupo | % con hijo al año (control) | Promedio k = 0–9 | p | Años 0–4 | Años 5–9 | Pre (−4 a −2) p |
|---|---|---|---|---|---|---|
| h0: sin hijos (46%) | 6,1% | −0,15 pp | 0,42 | −0,09 | −0,24 | 0,94 |
| h1: 1 hijo (30%) | 6,8% | −0,09 pp | 0,68 | 0,00 | −0,24 | 0,80 |
| h2: 2 o más (24%) | 4,3% | −0,20 pp | 0,30 | −0,14 | −0,30 | **0,02** |

**En palabras simples (para mí):**
- **Ningún grupo tiene un efecto claro.** Los tres dan casi lo mismo: −0,1 a −0,2 pp, no significativo. Es el mismo número que la muestra total (−0,15).
- **h0 (primer hijo):** sin efecto (−0,15 pp, p = 0,42), con pre-tendencias limpias. **El jardín no cambia la decisión de ser madre.** Esto reemplaza a `es_madre`, que no servía.
- **h1 (ya tiene un hijo):** nada en los primeros cinco años (0,00); algo negativo después (−0,24), no significativo.
- **h2 (dos o más):** igual de chico. Tiene algo de diferencia antes de la apertura (p = 0,02, por k = −4 = +0,6).
- **En una frase:** el efecto (casi nulo) en fertilidad es igual sin importar cuántos hijos tenía la mujer. No hay un grupo donde el jardín cambie la fertilidad.

**Notas finales de fertilidad (para mí, 16/11):**

*`es_madre`:* no sirve para medir el efecto del jardín. Como acumula (una vez madre, siempre madre), cualquier diferencia de nivel entre UV tratadas y control se va sumando y parece tendencia. Con EF de mujer, los puntos forman una línea que baja de forma continua desde antes de la apertura hasta después, sin quiebre: es una tendencia que ya existía, no un efecto. A nivel UV da lo contrario (sube un poco), con intervalos enormes. → No se usa. Para "ser madre" se usa `tuvo_hijo` en las mujeres sin hijos antes de 2014.

*`tuvo_hijo` por hijos previos (h0 / h1 / h2):* el jardín no cambia la fertilidad en ningún grupo (−0,1 a −0,2 pp, n.s.), igual que la muestra total. Sin hijos: sin efecto y pre-tendencias limpias → no cambia la decisión de ser madre. Con hijos: tampoco; si el jardín hiciera postergar el siguiente hijo, se vería aquí, y no se ve. → El efecto nulo es parejo. **Decisión: este gráfico no va**, pero se usa para decir que no hay heterogeneidad por hijos previos.

*`hijos_total`:* = `hijos_pre2014` + `nac_acum` → mismo problema de acumulación. No se usa.

*Pendiente en fertilidad:* tamaño de UV (bloque 7), mudanzas en la muestra de fertilidad (bloque 6), decidir si EF de mujer va como robustez.

**Resumen de fertilidad en una frase:** el jardín no tiene un efecto claro en la fertilidad: la probabilidad de tener un hijo baja muy levemente (~2%, no significativo), igual en mujeres con y sin hijos previos, y esa leve baja podría ser la continuación de una tendencia anterior.

---

## RESULTADOS PRINCIPALES (hasta aquí, en mis palabras, 16/11)

1. **Primera etapa:** el jardín aumenta la matrícula de los niños de 0–4 de la UV en 3,1 pp (10%), de inmediato.
2. **Empleo:** aumenta 1 pp (2%), de forma gradual. **El resultado más firme**: se sostiene en todas las versiones (balanceada, EF de mujer).
3. **Ingreso de las madres de la UV:** aumenta 11 mil pesos al mes (4%), también gradual.
4. **¿De dónde viene?** Principalmente de **madres que no trabajaban y empiezan a trabajar**. Lo mismo con los meses: casi todo viene de las que entran al empleo, porque las que ya trabajaban lo hacían los 12 meses.
5. **La tincada de las horas:** **si** las que ya trabajaban ganan algo más (en la muestra completa parece que sí; siguiendo a las mismas madres no se confirma), como ya trabajaban los 12 meses tendría que ser por **más horas o mejor sueldo**, que no observamos. Es una hipótesis, no un hallazgo.
6. **Fertilidad:** sin efecto claro (leve baja de ~2%, no significativa, igual en mujeres con y sin hijos).

**Lo que queda (robustez y heterogeneidad):** 6. mudanzas (`sa_mov`, robustez de composición) · 7. tamaño de UV (heterogeneidad) · 8. HonestDiD (robustez de pre-tendencias).

---

## 6. Robustez: mudanzas y composición (`sa_mov`)

Gráfico: `graficos/mudanzas_sa_mov.pdf` (3 paneles; madres y mujeres 18–35). Desde 2017; k = 9 no se estima en llegadas ni salidas.

| Resultado (madres) | Nivel control | Promedio k = 0–8 | p | Pre (−4 a −2) p |
|---|---|---|---|---|
| Llegadas | 10,5% | −0,02 pp | 0,97 | 0,84 |
| Salidas | 10,1% | +0,64 pp | 0,04 | 0,50 |
| Número de madres (log) | — | +4,1% | 0,047 | 0,11 |

Mujeres 18–35: casi idéntico (llegadas −0,04; salidas +0,53, p = 0,09; número +4,6%, p = 0,04).

**En palabras simples (para mí):**
- **Llegadas: cero.** El jardín **no atrae** madres a la UV. Ni antes ni después hay diferencias. **Esta es la prueba clave:** si el empleo de la UV subiera porque llegan madres que quieren trabajar, las llegadas subirían, y no suben.
- **Salidas: sin cambio real.** El promedio post da +0,6 pp "significativo", pero **antes de la apertura también están en +1 pp** (k = −4 a −2). Lo único bajo es el año de referencia (k = −1). O sea, antes y después son iguales; no es un efecto del jardín, es que el año base salió bajo.
- **Número de madres: crece, pero ya venía creciendo antes.** Antes de la apertura los puntos van de −7% (k = −4) a −2% (k = −2), y después siguen subiendo (+3 a +8%). Es **una línea continua**: las UV tratadas son UV que **ya estaban creciendo** antes del jardín. Probablemente los jardines se abren donde la población crece (más demanda). No es el jardín el que trae madres (eso lo diría llegadas, y da cero).
- **¿Afecta los resultados?** No parece: (1) las llegadas no cambian; (2) el empleo no tiene pre-tendencias aunque el número de madres sí; (3) en la balanceada (mismas madres) el empleo da igual. El crecimiento viene sobre todo de **madres que entran por primera vez al RSH** en UV que crecen, no de mudanzas.
- **Sobre la duda del ingreso (4.5b):** como las llegadas no suben, la diferencia de ingreso entre nivel UV y EF de mujer **no viene de madres que se mudan** a las UV tratadas. Si es composición, es por las madres que **entran a la muestra** (nuevas en el RSH), lo que calza con que la balanceada dé menos ingreso.
- **En una frase:** el jardín no hace que lleguen ni que se vayan madres; las UV tratadas crecen, pero ya crecían antes. Los resultados no vienen de mudanzas.

---

**PROBLEMA DETECTADO 18/11 (llegadas y salidas):** `tasa_llegada` y `tasa_salida` solo existen desde 2017 (N ≈ 34 mil = 8 años). Las cohortes **2015, 2016 y 2017 no tienen k = −1** en estos resultados, así que todos sus dummies post suman 1 y son colineales con el EF de UV: Stata omite uno (su último año, 2024) y sus coeficientes quedan **relativos a 2024, no a k = −1**. Señales: k = 9 sale 0 sin ee (omitido de la cohorte 2015); k = 8 con ee de 0,18 (absurdamente chico). Consecuencias: k = 7 y 8 vienen solo de esas cohortes (no se interpretan); k = 0–6 mezclan cohortes 2018+ (bien normalizadas) con 2015–2017 (mal normalizadas). Si las llegadas hubieran subido de forma constante después de la apertura en 2015–2017, esto lo escondería (sesgo hacia cero). **`ln_n_mujeres` no tiene el problema** (existe 2014–2024). **Decisión sugerida para la tesis:** no mostrar llegadas/salidas; usar tasas descriptivas (8,3 vs 7,9%), panel balanceado y EF de mujer. **Paper:** re-estimar `sa_mov` sin las cohortes 2015–2017.

---

## 7. Intensidad del tratamiento según la población de la UV

**Planteamiento (decidido 16/11): intensidad.** Un jardín tiene cupos parecidos donde sea. En una UV menos poblada, cubre a una proporción mayor de los niños → tratamiento **más intenso**. Si el jardín funciona a través de los niños que entran, el efecto en las madres debería ser mayor donde entran más niños. Se presenta como **intensidad**, no como ruralidad (no sabemos si las menos pobladas son rurales). La división por superficie o ruralidad queda para el paper. Texto sugerido: *"en UV con menor población, donde un jardín cubre a una mayor proporción de los niños, los efectos en matrícula y empleo son mayores"*.

Por qué podría pasar (de más a menos probable): (1) **intensidad** (la evidencia: matrícula y empleo suben juntos y en proporción parecida); (2) menos alternativas de cuidado (el jardín no le quita niños a otro); (3) madres distintas (si algunas son UV de mayores ingresos); (4) ruido (84 UV).


**Ojo con el nombre (Micaella, 16/11):** no es "tamaño" (superficie), es **población RSH de la UV en 2014** (`pob_base`). Mediana = 614 personas. Se llama **"UV más pobladas / menos pobladas"** (según población RSH), no "grande / chica".

Una UV con poca población RSH puede ser: (1) **rural extensa** (muchos km², pocos habitantes); (2) **urbana chica**; o (3) **urbana de mayores ingresos** (mucha gente, pero pocos inscritos en el RSH, que se concentra en hogares vulnerables). No se puede verificar con esta extracción: la clasificación está en el RIS (`uv_tamano.dta`) y no hay superficie ni indicador rural. Para el paper: cruzar con la superficie de las UV (shapes locales) o con un indicador rural/urbano.

Tratadas: 235 más pobladas, **84 menos pobladas** (control: 2.000 / 2.151). El efecto en las menos pobladas es mucho menos preciso.

### 7.1 Matrícula según población de la UV

Gráfico: `graficos/het_pob_matricula.pdf`. Promedios ponderados con los pesos de todas las tratadas (aproximación).

| | N (UV) | Media control | Promedio k = 0–9 | Años 0–4 | Años 5–9 | Pre p |
|---|---|---|---|---|---|---|
| Más poblada | 24.003 (2.230) | 34,2% | **+2,8 pp** (ee 0,37) | +2,9 | +2,7 | 0,69 |
| Menos poblada | 21.785 (2.192) | 32,7% | **+7,1 pp** (ee 1,21) | +6,8 | +7,6 | 0,60 |
| Diferencia (menos − más poblada) | | | **+4,3 pp, p = 0,001** | | | |

**En palabras simples (para mí):**
- **En las UV menos pobladas, el jardín sube la matrícula 2,5 veces más** (+7 pp vs +3 pp). La diferencia es significativa.
- **Tiene sentido:** un jardín tiene un número de cupos parecido donde sea. En una UV con pocos niños, esos cupos cubren a una proporción mucho mayor de ellos. En una UV con muchos niños, el mismo jardín se "diluye".
- **Esto va al revés de la hipótesis inicial** (que las UV menos pobladas diluían el efecto): en matrícula, el efecto **es más grande** donde hay menos población.
- Antes de la apertura las menos pobladas están algo bajo cero (−1,5 a −2,4), pero con intervalos enormes y sin significancia (p = 0,60).
- **Qué esperar en empleo:** si el mecanismo es "más niños en jardín → más madres trabajando", el empleo también debería subir más en las UV menos pobladas.

**Matrícula en %, por grupo (16/11):** base aproximada = media de las UV control de cada grupo (`media_ctr`), porque las descriptivas no traen el nivel de las tratadas en k = −1 por población. Más pobladas: +2,8 pp / 34,2% ≈ **+8%**. Menos pobladas: +7,1 pp / 32,7% ≈ **+22%** (de ~33 a ~40 niños matriculados de cada 100). → En las UV menos pobladas, el jardín aumenta la matrícula cerca de 22%, casi tres veces más que en las más pobladas.

### 7.2 Empleo e ingreso según población de la UV

Gráficos: `graficos/het_pob_empleo.pdf`, `het_pob_ingreso.pdf`.

| | Más pobladas | Menos pobladas | Diferencia |
|---|---|---|---|
| **Empleo** (promedio k = 0–9) | **+0,92 pp** (ee 0,28) | **+3,32 pp** (ee 1,17; p = 0,004) | +2,4 pp, **p = 0,046** |
| — años 0–4 / 5–9 | +0,59 / +1,50 | +2,64 / +4,49 | |
| — base (media control) / % | 55,4% / **+1,7%** | 50,0% / **+6,6%** | |
| **Ingreso con ceros** | **+10.456 $** (ee 2.928) | +28.421 $ (ee 15.974; p = 0,075) | +18 mil, p = 0,27 |
| — base / % | 340 mil / +3,1% | 279 mil / +10% | |
| Pre (−4 a −2) p: empleo / ingreso | 0,58 / 0,76 | 0,42 / 0,94 | |

**Matrícula vs empleo (prueba del mecanismo):**

| | Matrícula | Empleo | Empleo / matrícula |
|---|---|---|---|
| Más pobladas | +2,8 pp | +0,9 pp | 0,33 |
| Menos pobladas | +7,1 pp | +3,3 pp | 0,47 |

**En palabras simples (para mí):**
- **En las UV menos pobladas, el empleo sube ~3,5 veces más** (+3,3 pp, un 6,6% más, vs +0,9 pp en las más pobladas). La diferencia es significativa (p = 0,046).
- **Esto es una muy buena noticia para el mecanismo:** donde el jardín mete más niños al jardín (menos pobladas: 2,5 veces más matrícula), **también** sube más el empleo de las madres. El efecto en empleo **acompaña** al efecto en matrícula: por cada punto de matrícula, el empleo sube ~0,3–0,5 puntos en los dos grupos. Calza con "jardín → más niños matriculados → más madres trabajando".
- En las menos pobladas el empleo sube **desde el primer año** (k = 0: +1,5 pp), no tan gradual.
- **Ingreso:** mismo patrón (+28 mil, ~10%, en las menos pobladas vs +10 mil, ~3%, en las más pobladas), pero las menos pobladas son muy imprecisas (solo 84 UV) y la diferencia no es significativa.
- **Las más pobladas dan casi lo mismo que el resultado general** (+0,9 pp). Es lógico: son 235 de las 319 tratadas y tienen más madres.
- **Tu hipótesis inicial va al revés:** el efecto no se diluye en las menos pobladas, sino que es **más grande**, porque el jardín cubre a una proporción mayor de los niños.
- **Cuidado:** las menos pobladas son solo 84 UV, sus intervalos son anchos y no sabemos si son rurales, urbanas chicas o de mayores ingresos.

#### 7.2b Empleo por grupo, en detalle (16/11)

**Más pobladas** (235 UV tratadas, ~300 madres por UV en 2018): antes plano (p = 0,58); la misma rampa del resultado general (k = 0: 0,0; k = 1–2: +0,5–0,6; k = 3–4: +0,8–1,1; k = 5–7: +1,2–2,1). Promedio **+0,9 pp (+1,7%** sobre ~55%). Años 0–4: +0,6; años 5–9: +1,5. ≈ **3 madres más trabajando por UV**.

**Menos pobladas** (84 UV tratadas, ~45 madres por UV en 2018): antes sin diferencias significativas (p = 0,42; k = −4 = −2,9 con intervalo enorme). Sube **desde el primer año** (k = 0: +1,5) y sigue creciendo (k = 1–2: +2,2–2,6; k = 3–4: +3,3–3,7; k = 5–7: +4,2–5,6). Promedio **+3,3 pp (+6,6%** sobre ~50%). Años 0–4: +2,6; años 5–9: +4,5. ≈ **1,5 madres más trabajando por UV**.

**En % es mayor en las menos pobladas; en número de madres, en las más pobladas** (3 vs 1,5). Calza con intensidad.

**Alerta: las UV tratadas menos pobladas crecieron muchísimo** (`desc_lab / uv`, madres por UV): tratadas menos pobladas 35 (2014) → 107 (2024), **×3**; control menos pobladas 24 → 40 (×1,7); tratadas más pobladas 251 → 328 (×1,3). Posible explicación: **barrios nuevos** (vivienda social) donde el jardín se construye junto con las casas y llegan familias jóvenes. Si es así, parte del efecto podría ser composición. En contra: el empleo no tiene pre-tendencias en ese grupo. No hay versión balanceada por población para descartarlo (para el paper: balanceada y EF de mujer por población).

**En simple:** en las UV menos pobladas el efecto en empleo es claramente mayor en %, pero son pocas UV, crecieron mucho y podrían ser barrios nuevos. Resultado **sugerente, no concluyente**.

**DECISIÓN (Micaella, 16/11): la heterogeneidad por población (intensidad) NO va en la entrega del viernes 20/11. Queda para el paper.** Las notas de 7.1–7.2b quedan como registro. Para el paper: superficie o ruralidad, balanceada y EF de mujer por grupo, revisar si las UV menos pobladas tratadas son barrios nuevos.

---

## 8. Robustez: HonestDiD (Rambachan y Roth)

**Qué hace:** pregunta cuánto tendría que fallar el supuesto de tendencias paralelas **después** de la apertura para que el efecto dejara de ser distinto de cero. Usa las diferencias de **antes** como referencia de qué tan grandes podrían ser.
- **Magnitudes relativas (Mbar):** "después de la apertura, el desvío de tendencias paralelas puede cambiar de un año a otro hasta Mbar veces el mayor cambio observado antes". Mbar = 1 → tan grande como lo peor que se vio antes. **Breakdown** = el Mbar más grande con el que el efecto sigue siendo distinto de cero.
- **Suavidad (M):** permite que haya una tendencia **lineal** previa que sigue después; M = 0 → tendencia exactamente lineal.
- Paquete R `HonestDiD` (instalado localmente 16/11 en `~/Library/R/library`). Script: `honest.R` / `honest2.R` (scratchpad; copiar a `RIS/20261116/` si se quiere guardar). Pre = k = −4 a −2 (sin el agrupado; con el agrupado, abajo). Objetivo = efecto promedio de k = 0–4 (ponderado) y k = 4. Con el promedio de k = 0–9 los intervalos explotan, porque los desvíos se acumulan 10 años.

**Resultados (IC 95% robusto, efecto promedio k = 0–4):**

| | Original | Mbar = 0,25 | Mbar = 0,5 | Mbar = 1 | **Breakdown Mbar** | Suavidad M = 0 |
|---|---|---|---|---|---|---|
| **Matrícula (pp)** | [2,4; 3,7] | [1,9; 4,3] | [1,0; 5,2] | [−0,8; 7,0] | **0,75** | [2,0; 4,6] ✔ |
| **Empleo (pp)** | [0,1; 1,1] | [−0,2; 1,4] | [−0,7; 1,9] | [−1,7; 2,9] | **0,10** | [−0,5; 1,2] ✘ |
| Empleo con agrupado k ≤ −5 | [0,1; 1,1] | [−1,1; 2,3] | | | < 0,25 | [−0,01; 1,6] (justo) |
| **Ingreso (miles $)** | [2,7; 11,3] | [−0,04; 14,0] | [−4,3; 18,2] | | **0,20** | [−4,1; 11,5] ✘ |
| Tuvo hijo (pp) | [−0,29; 0,15] | incluye 0 | | | (nunca distinto de 0) | incluye 0 |

En k = 4 sola: empleo ✘ con Mbar = 0,25; ingreso ✔ con Mbar = 0,25 ([3,0; 28,9]); empleo con agrupado y M = 0 ✔ ([0,03; 2,7]).

**En palabras simples (para mí):**
- **Matrícula: muy robusta.** Aguanta desvíos de hasta 3/4 de lo peor que se vio antes, y también aguanta una tendencia lineal. La primera etapa está firme.
- **Empleo: robustez limitada.** El efecto se mantiene solo si los desvíos después de la apertura son **muy chicos** (hasta un 10% de los cambios que se vieron antes). Y si se permite que una tendencia lineal previa siga después, ya no se distingue de cero.
- **¿Por qué?** Dos razones: (1) el efecto es **chico y gradual**, una rampa, y una rampa se parece mucho a una tendencia; (2) los coeficientes previos son imprecisos (k = −4: −0,32 ± 0,86), así que HonestDiD tiene que "permitir" desvíos relativamente grandes. Los previos van de −0,32 a 0 (una leve pendiente hacia arriba, no significativa), y extrapolar esa pendiente explica parte de la rampa.
- **Ingreso:** parecido al empleo (breakdown 0,20).
- **Fertilidad:** nunca fue distinta de cero, y sigue igual.

**Qué dice (y qué no):**
- **No dice** que el efecto en empleo sea falso. Dice que, **solo con el supuesto de tendencias paralelas**, la evidencia no basta para descartar que una tendencia previa (chica, no significativa) explique la rampa.
- **Lo que apoya que es un efecto real, más allá de HonestDiD:**
  1. **dentro de cada cohorte** (4.1b), el empleo está plano en los años previos y empieza a subir **recién después de su propia apertura**, que cae en años calendario distintos. Una tendencia previa se vería también antes;
  2. el empleo sube **más donde la matrícula sube más** (UV menos pobladas, 7.2; esto no va en la entrega del viernes, pero sirve como respaldo);
  3. se repite en la balanceada y con EF de mujer;
  4. antes de la apertura, los coeficientes cercanos están planos (p = 0,58).
- **Cómo decirlo:** "La matrícula es robusta a violaciones sustanciales de tendencias paralelas. El efecto en empleo es robusto solo a violaciones pequeñas, lo que refleja que es un efecto gradual y de magnitud modesta, difícil de distinguir estadísticamente de una tendencia previa leve. Otros patrones (dentro de cada cohorte y según la intensidad del tratamiento) apoyan su interpretación causal."

**HonestDiD explicado con un gráfico (`graficos/honestdid_explicacion.png`):** línea recta ajustada a los puntos previos (k = −4 a −1) y extendida después.
- **Matrícula:** la tendencia previa va levemente **hacia abajo** (−0,12 pp/año). Si siguiera, la matrícula bajaría, pero subió +3 pp de golpe → la tendencia no puede explicar el efecto (si existiera, el efecto real sería mayor). **Robusta.**
- **Empleo:** la tendencia previa va levemente **hacia arriba** (+0,12 pp/año, no significativa). Extendida, pasa cerca de los puntos: en k = 4 daría +0,7 (efecto +1,0); en k = 7 daría +1,0 (efecto +2,2). → Parte de la rampa **podría** ser esa tendencia. **Sensible.**
- Matices: la pendiente previa no es significativa (podría ser plana), e incluso extendiéndola, el efecto queda arriba en los años altos (habría efecto, más chico).
- **En simple:** la matrícula sube de golpe y no se parece a una tendencia → robusta. El empleo sube de a poco y se parece a una tendencia leve que podría venir de antes → hay que decirlo con más cautela.
- Guía de Baker et al.: recomienda este análisis de sensibilidad (Rambachan y Roth 2023) porque mirar los puntos previos no basta. Buscar la sección exacta (límites de las pruebas de pre-tendencias).

**¿Y si se incluye k ≤ −5? (pregunta de Micaella, 16/11)** — `graficos/honestdid_empleo_con_bin.png`
- Sin el agrupado: la tendencia previa del empleo va **hacia arriba** (+0,12 pp/año) y explica parte de la rampa.
- **Con el agrupado** (+0,9 en k ≤ −5): la tendencia se da vuelta y va **hacia abajo** (−0,14 pp/año). Extendida, predice que el empleo bajaría, pero subió → no explica nada; el efecto sería mayor.
- HonestDiD con el agrupado (versión tendencia lineal, M = 0): k = 4 **distinto de cero** [+0,03; +2,7]; promedio k = 0–4 justo en el límite [−0,01; +1,6]. (Con magnitudes relativas empeora, porque el salto entre k ≤ −5 y k = −4 es grande.)
- Ojo: k ≤ −5 junta años lejanos y pocas cohortes; tratarlo como "un año" es una aproximación.
- **En simple:** no hay una tendencia previa clara. Con los años cercanos parece subir un poco; con todos, parece bajar. Ninguna es significativa. HonestDiD sin el agrupado es pesimista porque considera el peor caso. El empleo es menos robusto que la matrícula, pero no hay evidencia de que una tendencia previa explique el efecto.

### 8.x HonestDiD: resumen para anotar (16/11)

- **Qué es:** un análisis de sensibilidad (Rambachan y Roth 2023, recomendado en la guía de Baker et al.). Pregunta: si después de la apertura las tendencias de tratadas y control se separaran un poco, ¿el efecto seguiría siendo positivo? Usa lo que se movieron **antes** como regla para medir "un poco". El **punto de quiebre** es cuánta separación aguanta el efecto antes de dejar de ser distinto de cero.
- **No dice que haya pre-tendencia.** Los puntos previos no son significativos (p = 0,58). Es una pregunta hipotética.
- **Matrícula: muy robusta** (quiebre 0,75). Sube de golpe y no se parece a una tendencia.
- **Empleo: robusto solo a separaciones pequeñas** (quiebre 0,10). Es esperable: el efecto es chico y gradual, y una rampa se parece a una tendencia. Si se incluyen los años más lejanos (k ≤ −5), la "tendencia" previa se da vuelta y va hacia abajo, y el efecto en k = 4 sí resiste.
- **Ingreso:** parecido al empleo (quiebre 0,20). **Fertilidad:** nunca fue distinta de cero.
- **Qué respalda el efecto en empleo, además:** no hay pre-tendencias significativas; dentro de cada cohorte sube recién después de su propia apertura; se repite en la balanceada y con EF de mujer.
- **Cómo decirlo:** "El efecto en empleo es significativo y no presenta pre-tendencias. El análisis de sensibilidad de Rambachan y Roth muestra que es robusto a desviaciones pequeñas de tendencias paralelas, lo que es esperable para un efecto gradual y de magnitud modesta. El efecto en matrícula es robusto a desviaciones sustanciales."
- **Dónde va:** sección de robustez o anexo.
- **En una frase:** el empleo sigue siendo el resultado principal; HonestDiD solo dice que, por ser chico y gradual, hay que presentarlo con algo de cautela.

---

## 9. Revisión de cobertura: ¿se vio todo? (16/11)

**Resultado que faltaba: `n_hijos_menor5` (madres, nivel UV).** Media control 0,52. Promedio k = 0–9: −0,002 (p = 0,56); años 0–4: 0,000; años 5–9: −0,006 (p = 0,27). Pre p = 0,36. → **El jardín no cambia cuántos hijos pequeños tienen las madres.** Sirve como robustez del mecanismo: el aumento del empleo **no** viene de que las madres tengan menos hijos pequeños (calza con el resultado nulo de fertilidad).

**Lista completa de la extracción y su estado:**

| Archivo / modelo | Estado |
|---|---|
| Primera etapa: `sa_w`, `sa_w_bal` | ✔ revisado (bloque 3) |
| Primera etapa: más / menos pobladas | ✔ revisado → paper (bloque 7) |
| Laboral: `sa_w`, `sa_w_bal` (5 resultados) | ✔ revisado (bloque 4) |
| Laboral: `n_hijos_menor5` | ✔ revisado ahora |
| Laboral: más / menos pobladas | ✔ revisado → paper |
| Laboral: `sa_mov` | ✔ revisado (bloque 6) |
| EF mujer laboral: `sa_indm`, `sa_indm_bal` | ✔ revisado (4.5) |
| Fertilidad: `sa_w`, `sa_w_bal` (5 resultados) | ✔ revisado (bloque 5) |
| Fertilidad: `sa_w_h0/h1/h2` | ✔ `tuvo_hijo` revisado; `nac_acum` por grupo no (acumulado, no sirve) |
| Fertilidad: más / menos pobladas | ✘ no revisado → paper (decisión de no incluir la heterogeneidad por población) |
| Fertilidad: `sa_mov` | ✔ revisado (bloque 6) |
| EF mujer fertilidad: `sa_indm`, `sa_indm_bal` | ✔ revisado (5.3, 5.4) |
| EF mujer fertilidad: `sa_indm_h0/h1/h2` | ✘ no revisado (robustez de algo que no va como gráfico) |
| Descriptivas, tendencias, balance | ✔ revisado (bloque 2) |
| `anotaciones.txt` | ✔ revisado (1.5); faltantes anotados |

**Robustez de extracciones anteriores (paper, no tesis):** en la extracción 10/11 hay Callaway-Sant'Anna (≈ Sun y Abraham), UV con jardín en 2014 como control y todas las mujeres v60. Son de una versión anterior de la muestra y variables; por la decisión del 06/11 quedan para el paper.

**`n_hijos_menor5`: para qué era y qué dice (recordatorio, 16/11).** Gráfico: `graficos/lab_n_hijos_menor5.pdf`.
- **Para qué:** en el `02` está como "composición: hijos menores de 5 por madre". Viene de la idea del 06/11: lo que importa es cuán "tratada" está cada madre, y solo puede usar el jardín si tiene un hijo pequeño. Responde: (1) ¿cambia la composición de madres que pueden usar el jardín? (2) ¿el empleo sube porque las madres tienen menos hijos pequeños (otro mecanismo, no el cuidado)?
- **Resultado:** antes, levemente sobre cero y bajando (p = 0,36); años 0–5: exactamente cero; años 6–9: levemente negativo (−0,007 a −0,019 hijos por madre), no significativo. 0,01 = 1 hijo por cada 100 madres (media 0,52).
- **En simple:** el jardín no cambia cuántos hijos pequeños tienen las madres. El empleo sube con los mismos hijos pequeños, lo que es consistente con el mecanismo de cuidado. Calza con fertilidad nula. Ya se había visto en la versión anterior (traspaso: "no cambia con la apertura"); se confirma.
- **¿Por qué baja al final (k = 6–9)? (pregunta de Micaella, 16/11):** son madres de UV con jardín desde 2015–2018, observadas en 2021–2024. Es la **leve baja de nacimientos** de `tuvo_hijo` (años 5–9): un hijo menor de 5 en k nació en los 5 años anteriores. Suma de efectos de `tuvo_hijo` en los 5 años anteriores vs efecto en hijos < 5: k = 6: −0,007 vs −0,007; k = 7: −0,008 vs −0,008; k = 8: −0,014 vs −0,012; k = 9: −0,019 vs −0,019. Calzan casi exacto (muestras distintas, así que la precisión es en parte coincidencia, pero dirección y tamaño son consistentes). → Es la misma leve baja de fertilidad, vista desde otro lado; ninguna es significativa. No afecta al empleo: es < 2 hijos pequeños por cada 100 madres, solo al final, y el empleo ya subía desde k = 1 con hijos pequeños idénticos.
- **Título sugerido:** "Hijos pequeños por madre: ¿el empleo sube porque cambian los hijos que hay que cuidar?"
- **Corrección (17/11, con `graficos/hijos_menor5_por_anio.png`):** año a año (`desc_lab / por_anio`), los hijos menores de 5 por madre caen de 0,69 a 0,38 **igual en tratadas y control** (las madres envejecen y sus hijos entran al colegio; se cancela en la regresión). La diferencia T − C es mínima y **baja de forma gradual desde 2014**: +0,9 por 100 madres (2014) → +0,1 (2019) → −0,6 (2024). O sea, la baja del final **no es solo posterior al jardín**: es una tendencia lenta que ya venía de antes (los puntos previos del estudio de eventos también bajan: +0,009, +0,007, +0,002). Probable causa: las tratadas tenían un poco más de hijos al inicio y esa ventaja se diluye. **En simple:** no es un efecto del jardín, es < 1 hijo pequeño por cada 100 madres, y no afecta al empleo.

---

## 10. Tabla principal (LaTeX/PDF, 17/11)

Archivo: `tablas/tabla_principal.tex` y `.pdf`. Panel A = muestra completa; Panel B = balanceada. Columnas: nivel previo de tratadas (k = −1), efecto promedio k = 0–9 (ponderado por observaciones tratadas por k; ee de la V), %, años 0–4, años 5–9, prueba de pre-tendencias (k = −4 a −2), N. Filas: matrícula, empleo, ingreso con ceros, ingreso de las que trabajan, meses (todas), meses (las que trabajan), tuvo hijo.

Detalles: meses de las que trabajan da +0,04 con p = 0,097 (una estrella, p < 0,1; no significativo al 5%). Los pesos de los resultados "de las que trabajan" usan todas las madres por k (aproximación). Niveles de meses aproximados (promedio de tratadas 2014–2019). No incluye EF de mujer (pendiente la respuesta de los profes) ni HonestDiD (va en robustez).

**Decisión (Micaella, 17/11): meses de las que trabajan = "significativo al 10%".** Redacción: *"Entre las madres que ya trabajaban, los meses trabajados aumentan levemente (0,04 meses al año, significativo al 10%), pero el efecto es muy pequeño y no se observa en el panel balanceado."* (Corrige las menciones anteriores de "no significativo": no lo es al 5%, sí al 10%.)

**`nac_acum` a nivel UV (lo que importa), con intervalos (17/11)** — `graficos/uv_nac_acum_vs_suma.png`
- Antes: `nac_acum` levemente bajo cero (−0,1 a −0,3), no significativo (p = 0,25); la suma de `tuvo_hijo` en cero.
- Después: van en direcciones opuestas (k = 9: `nac_acum` +2,85 ± 3,9; suma de `tuvo_hijo` −2,29 ± 2,5), pero **los intervalos se traslapan en todos los años** y ninguno es significativo.
- **Honestamente:** a nivel UV no hay una prueba en los datos de que `nac_acum` esté mal. Hay (1) la razón teórica (un acumulado compara niveles de natalidad, no cambios; es por la **definición** de la variable, no un error de código), (2) puntos que divergen sin significancia, y (3) la evidencia más fuerte, que viene de EF de mujer.
- **Decisión:** `tuvo_hijo` sigue como principal por la razón teórica. No es grave mostrar `nac_acum` en el anexo: a nivel UV dice lo mismo (sin efecto significativo).
- WhatsApp a los profes reescrito centrado en nivel UV (ver conversación 17/11).

**¿Por qué `nac_acum` y la suma de `tuvo_hijo` van en direcciones opuestas? (explicación 17/11)**
- **Naranjo (suma de `tuvo_hijo`):** cada año = (brecha de natalidad T − C ese año) **menos** (esa brecha en k = −1); después se suman. Pregunta: ¿la brecha **cambió** respecto de antes del jardín? (Es la pregunta de DiD.)
- **Azul (`nac_acum`):** = cuántos hijos **más** acumularon las tratadas que las control desde k = −1. **No** le resta la brecha de antes. Pregunta: ¿las tratadas tuvieron más hijos que las control?
- **Ejemplo:** brecha antes = 0,5 por 100; después = 0,3. Naranjo: −0,2 cada año → −0,2, −0,4, −0,6 (baja). Azul: +0,3 cada año → +0,3, +0,6, +0,9 (sube). **Direcciones opuestas, y las dos son "verdad":** el naranjo dice que la ventaja de las tratadas se achicó un poco; el azul acumula una ventaja que ya existía antes del jardín.
- Algebraicamente: azul − naranjo = (k + 1) × (brecha en k = −1) (+ composición a nivel UV: las que entran traen sus hijos acumulados).
- **En simple:** el azul suma una diferencia que ya existía antes del jardín; el naranjo mira solo el cambio después del jardín, que es lo que interesa.

**Tabla de EF de mujer (17/11):** `tablas/tabla_ef_mujer.tex` y `.pdf`. Panel A = todas; Panel B = balanceadas. Mismo formato que la tabla principal (sin matrícula, que no tiene EF de mujer). Niveles previos calculados de `desc_indm_*` (mujeres tratadas en k = −1, ponderado). Empleo: +0,51 pp (p = 0,056) / bal +0,66 (p = 0,016). Ingreso y meses: n.s. `tuvo_hijo`: −0,15 / −0,21, n.s., **pre-tendencias p = 0,01**.

**Columnas de unidades en las tablas (17/11):** tabla principal = "N (UV-año)" + "UV". Tabla EF de mujer = "N (mujer-año)" + "Mujeres" (584.721 madres / 754.518 en fertilidad; balanceadas 357.063 / 431.345). En "las que trabajan": **≈316.000** (bal ≈192.000), aproximado = 54% de mujer-años con empleo × total de mujeres; es un **mínimo** (toda mujer con al menos un año de empleo entra). UV de origen en la nota.

**Pendiente para la próxima sesión RIS (paper):** agregar `meses_todas` y `meses_trab` a `tend_lab` (en el `02`, junto a `emp` e `ing`). Ahora el nivel previo de meses en la tabla principal es aproximado (≈4,8 / ≈8,8); la tabla de EF de mujer (`desc_indm_lab`, k = −1) da exactamente 4,8 y 8,8, lo que confirma la aproximación. Descuido al diseñar `tend_lab` (06/11). No afecta ninguna estimación.

---

## COMENTARIO DEL PROFESOR (17/11) — IMPORTANTE

> "'En mayor medida por mayor ingreso de las que trabajan.' No! Eso no lo podemos comprobar estimando la regresión y condicionando por las que trabajan. Sample selection bias! Creo que lo he dicho otras veces. Es más limpio: aumenta el empleo y el ingreso, punto (donde ingreso incluye 0s)."

**Qué implica:**
- **No interpretar** `ingreso_trab` ni `meses_trab` (resultados condicionados a trabajar): el jardín cambia quiénes trabajan → sesgo de selección.
- **No usar la descomposición** (4.4: "mitad más madres trabajan, mitad ganan más"), ni la "tincada de las horas", ni "en menor medida por mayores ingresos de las que ya trabajaban".
- **Mensaje:** aumentan el empleo y el ingreso (con ceros), punto. `meses_todas` (con ceros) sí se puede usar.
- **Tablas:** sacar las filas de "las que trabajan" (pendiente confirmar con Micaella).

---

## 11. Todas las mujeres v60 (pedido de los profes, "estimación tipo Carneiro") — 17/11

**No están en esta extracción.** Son del do-file `21`, extracción **10/11** (`RIS/20261110/coefs_lab_todas.csv`), revisadas el 11/11 (`RIS/20261110/resumen_resultados.md`, sección 3). Muestra: **todas** las mujeres v60 de 18–49, tengan o no hijos. Versión anterior de las variables (ingreso como `ingreso_rel`, no en pesos de 2024) y **sin matrices V** (no hay ee del promedio ni HonestDiD). Por la decisión del 06/11 quedaron fuera de la última sesión RIS.

Gráfico: `graficos/todas_mujeres_empleo.png` (madres finales 16/11 vs todas las mujeres 10/11).

| Empleo (pp) | Madres (16/11) | Todas las mujeres (10/11) |
|---|---|---|
| Antes (k = −4 a −2) | −0,32 / −0,10 / +0,12 | −0,05 / +0,01 / −0,08 |
| k = 1 / 3 / 5 / 7 | 0,52 / 0,83 / 1,24 / 2,20 | 0,21 / 0,42 / 0,74 / 1,29 |
| Promedio simple k = 0–9 | 1,12 | **0,57** |
| k ≤ −5 | 0,90 (n.s.) | **1,30 (significativo)** |

Ingreso relativo (`ingreso_rel`), promedio k = 0–9: madres 3,64 vs todas 3,01 (−17%).

**En palabras simples:**
- Con **todas** las mujeres, el efecto en empleo es **la mitad** que en las madres, con la misma rampa. Es lo esperable: el jardín mueve sobre todo a las mujeres con hijos pequeños; al sumar mujeres que no pueden usarlo, el efecto se diluye.
- **Esto es una buena prueba del mecanismo:** si el efecto viniera de algo que afecta a todas las mujeres del barrio (por ejemplo, más empleos en la zona), sería igual en todas. Que sea el doble en las madres apunta al **cuidado infantil**.
- Antes de la apertura, plano (k = −4 a −2), pero el agrupado k ≤ −5 es significativo aquí.
- **Limitación:** versión anterior, sin V. Para usarlo en la tesis habría que citarlo como "versión preliminar".

**Tablas actualizadas (17/11, por el comentario del profesor):** se sacaron las filas "ingreso de las que trabajan" y "meses de las que trabajan" de `tabla_principal` y `tabla_ef_mujer`. Nombres: "Ingreso laboral, incluye ceros" y "Meses trabajados (incluye ceros)".

**Sesgo de selección, explicado (para mí):** el ingreso de las que trabajan solo mira a las que trabajan, y el jardín cambia quiénes trabajan. Ejemplo: 4 madres; antes trabajan Ana (600) y Berta (400) → promedio de las que trabajan 500, con ceros 250. Después entra Carla (300) → promedio de las que trabajan 433 (¡baja!), con ceros 325 (sube). Nadie ganó menos; bajó solo porque entró alguien que gana menos. Al revés también puede subir sin que nadie gane más. → El promedio de las que trabajan mezcla "ganan distinto" con "cambió quién está", y no se pueden separar. El ingreso con ceros incluye siempre a todas → limpio. Por eso: "aumenta el empleo y el ingreso (con ceros), punto", y no se usa la descomposición.
- **Corrección (17/11):** las tablas se **restauraron** con las filas de "las que trabajan" (Micaella decide). La versión sin esas filas quedó aparte: `tablas/tabla_principal_sin_trab.*` y `tablas/tabla_ef_mujer_sin_trab.*`. Decisión pendiente.

**Segundo mensaje del profesor (17/11, 11:06):**
> "No es válida esa regresión. Estás condicionando por una variable que el mismo tratamiento afectó. [...] Lo que quieres estimar es qué ocurre con el salario de las mujeres que estarían trabajando no matter what (con y sin centro cercano). Esto no lo puedes obtener condicionando en trabajar, porque en esa muestra entrarían los compliers (mujeres que son inducidas a participar del mercado gracias a tener un centro). Nunca puedes condicionar una regresión por una variable que el mismo tratamiento afectó. Golden rule."

**En simple (para mí):**
- Tres tipos de madres: **A** trabaja con y sin jardín ("trabajarían igual"); **B** trabaja solo con jardín (**compliers**); **C** no trabaja nunca.
- Lo que quería saber: ¿cambia el sueldo de las **A** con el jardín?
- La regresión de "las que trabajan" compara: sin jardín = solo A; con jardín = A + B. Grupos distintos → el "efecto" mezcla el sueldo de las A con la llegada de las B. Si las B ganan menos, el efecto puede incluso caer.
- **Regla de oro:** nunca condicionar por una variable que el tratamiento afectó ("mal control"). Trabajar está afectado por el jardín → no se filtra por "las que trabajan". Aplica a `ingreso_trab` y `meses_trab`.
- **Para el paper:** cotas de Lee (Lee 2009) dan un rango para el efecto en el sueldo de las A.
- **Implicancia:** lo más coherente es sacar esas filas (versión `_sin_trab`) o, como mucho, ponerlas en el anexo con nota. Decide Micaella.

**DECISIÓN (Micaella, 17/11): se sacan de las tablas las filas de "ingreso de las que trabajan" y "meses de las que trabajan"** (regla de oro del profesor: no condicionar en una variable afectada por el tratamiento). Tablas finales: `tabla_principal` y `tabla_ef_mujer` con matrícula, empleo, ingreso con ceros, meses (todas) y tuvo hijo. Nombres de filas sin cambios.

---

## PENDIENTE PRÓXIMA SESIÓN RIS (paper): ingreso de las que trabajaban en 2014 (Micaella, 17/11)

- **Idea:** estimar el efecto del jardín en el ingreso de las madres que **ya trabajaban en 2014**. Solo saber si cambian sus ingresos.
- **Por qué sí es válido:** 2014 es antes de toda apertura (cohortes 2015+), así que "trabajaba en 2014" es una característica fija y previa, que el jardín no pudo afectar. No rompe la regla de oro (a diferencia de "trabaja ese año").
- **Cuidados:**
  1. Resultado = **ingreso con ceros** (si deja de trabajar cuenta 0). No volver a condicionar en trabajar en t.
  2. Mejor con **EF de mujer y UV fija (la de 2014)**, para seguir a las mismas mujeres y no mezclar mudanzas.
  3. Solo madres observadas en 2014 (excluye a las que entran después).
- **Variante:** las que trabajaban los 12 meses de 2014 (más cercanas a "trabajarían igual").
- Responde: ¿cambia el ingreso de las madres que ya trabajaban antes de la apertura? Muy cercano a las "always-takers" de Jorge, no idéntico.
- **Antes:** confirmar con Jorge que el subgrupo definido en 2014 le parece válido.
- Agregar también: meses en `tend_lab`; cotas de Lee (para el paper); conteo de nacimientos y tasa de natalidad poblacional (fertilidad).
