# Plan: última sesión RIS antes de la tesis

Acordado el 06/11/2026. Es la **última vez en el RIS antes de la tesis**: no se puede quedar nada fuera.
Los do-files corregidos se escriben en esta carpeta y se piden para **incorporar al RIS** (no se tipean a mano).
Cada cambio va marcado arriba con `* CAMBIO N:`. Base: las versiones que corrieron en el RIS (`RIS/20261104/`).

Estado: [ ] pendiente · [~] decidido, falta escribir · [x] escrito

---

## Decisiones tomadas

| # | Punto | Decisión | Do-files |
|---|---|---|---|
| 6 | **Correcciones del 04/11 (PRIMERO)** | Todo el `TODO_arreglos_RIS.md` de esta carpeta: `if g1` en `03`; `gen double uv_fija` en `08a` y `08b`; l.112 del `08a`; `nac_acum` por grupo en `08b` | `03`, `08a`, `08b` |
| 3 | **Ingresos en un solo estándar** | Pesos mensuales de 2024, deflactados por IPC. Quedan: empleo formal, ingreso con ceros, ingreso de las que trabajan. **Se eliminan** `ingreso_rel`, `ingreso_mes24`, `ln_ingreso` | `02`, `08a` |
| 3 | Ingreso de las que trabajan | Promedio entre madres con ingreso > 0. A nivel UV se pondera por `n_con_ingreso` | `02`, `08a` |
| 2 | **Meses trabajados** | `max(meses_con_renta, meses_cotizados_total)`. Resultado estimado, **en dos versiones**: (a) todas las madres, con 0 si no trabaja; (b) solo las que trabajan (¿trabajan más meses?) | `02`, `08a` |
| 4 | **Es madre** | `es_madre = (hijos_total > 0)`, acumulada (1 si tiene algún hijo, 0 si no). Con EF de mujer identifica el paso a primer hijo. Se muestra junto a `tuvo_hijo`, no lo reemplaza | `01`, `08b` |
| 5 | **Heterogeneidad por tamaño de UV** | Clasificación fija con población de la UV en 2014, armada una vez en el `02` y guardada; el `03` y el `01` la pegan con `merge`. Antes: `tab` de tratadas por grupo para elegir mediana o terciles | `02`, `03`, `01` |
| 7 | **HonestDiD** | Para todos los resultados principales; después se decide cuáles entran. Se hace aquí, con las V extraídas | Local |
| 8 | Muestra de fertilidad 18–35 en 2014 | Preguntar al profesor (él pidió la edad fija) | — |
| 1 | **Descriptivas de todas las muestras** | Do-file nuevo `25_descriptivas.do`. Contenido: ver abajo (en conversación) | `25` nuevo |
| — | Fuera de la tesis (paper) | `14` exposición, `21` todas las mujeres, `23` CS y stock, `24` UV desde 2022, vecinas | — |

## Descriptivas (`25_descriptivas.do` + líneas en `08a`/`08b`) — acordado 06/11

Todas separadas en tratadas y control. Guardadas en **pocas .dta** (una o dos por muestra), para no gastar elementos de la extracción.
Muestras: laboral, laboral balanceada, fertilidad 18–35 en 2014, fertilidad balanceada, niños de primera etapa (en el `25`); EF de mujer laboral y de fertilidad (líneas dentro del `08a` y el `08b`, después de la regla de entrada).

- **A. Tamaño y panel:** mujeres únicas y mujer-años; mujeres por año; por cohorte `g1`; por k; años observados por mujer, año de entrada, % balanceadas; UV por grupo y mujeres por UV.
  - **Agregado por Micaella:** mujeres **con hijo menor de 5** por k (cuántas de cada k pueden usar el jardín). En laboral y en EF laboral (`08a` necesita `n_hijos_menor5` en el `pq use`).
  - **Por UV (06/11):** tabla `uv_hijo5` en laboral (`25`) y EF laboral (`08a`, con UV fija). Por cohorte × año (→ k): número de UV y **promedio entre UV** de madres, madres con hijo menor de 5 y proporción con hijo menor de 5. No se extraen datos UV por UV.
- **B. Características, por año (no solo 2014):** edad, educación, hijos menores de 5, empleo, ingreso con ceros, ingreso de las que trabajan, meses (ya en pesos de 2024).
- **C. Hijos, por año:** solo hijos **menores de 5** (Micaella, 06/11: el total de hijos no sirve; lo que importa es cuán "tratada" está cada madre). Distribución 0, 1, 2, 3+ por año y madres con hijo menor de 5. Los niños por edad (0 a 4) están en la tabla de primera etapa.
- **D. Mudanzas:** % que cambia de UV cada año; % que se muda alguna vez; **en EF de mujer, % que en cada k ya no vive en su UV fija** (mide la atenuación).
- **E. Fertilidad:** nacimientos por año y por edad; % de madres en 2014.
- **F. Primera etapa:** niños por año y edad; tasa de matrícula por edad y año; niños por UV.
- **G. UV:** población 2014 y grupos de tamaño.

## ¿El tratamiento hace que las mujeres se muden? — agregado 06/11

Estimaciones nuevas, en el `02` (muestra laboral, UV-año, mismo Sun-Abraham, ponderado):
- `tasa_salida`: proporción de las mujeres de la UV en t−1 que en t viven en otra UV (asignada a la UV de **origen**).
- `tasa_llegada`: proporción de las mujeres de la UV en t que en t−1 vivían en otra UV (asignada a la UV de **destino**).
- `ln_n_mujeres`: log del número de madres en la UV (formaliza el 1,04 descriptivo de `tend_lab_entrada`).
- Cuidados: 2022 tiene mudanzas falsas por la cartografía (los EF de año lo absorben si afecta igual a ambos grupos); quienes entran por primera vez al RSH no son "llegadas".
- **En las dos muestras** (decidido 06/11): laboral en el `02` y fertilidad 18–35 en 2014 en el `01`.
- Es **robustez** (composición), no un resultado principal. **No** se agrega la tasa de entrada al RSH.

## Pendiente de decidir

- [x] **IPC (resuelto 06/11).** Factores a pesos de 2024 = producto de las variaciones a 12 meses de junio (INE, entregadas por Micaella), de junio de cada año a junio 2024. Junio aproxima el nivel de precios promedio del año. Chequeo: encadenando diciembre da 56,7%, contra 56,6% de la calculadora del INE (diferencia por redondeo).

  | Año | 2014 | 2015 | 2016 | 2017 | 2018 | 2019 | 2020 | 2021 | 2022 | 2023 | 2024 |
  |---|---|---|---|---|---|---|---|---|---|---|---|
  | Factor | 1,5644 | 1,4985 | 1,4381 | 1,4141 | 1,3796 | 1,3433 | 1,3093 | 1,2613 | 1,1212 | 1,0420 | 1 |

  Variaciones de junio usadas: 2015 4,4; 2016 4,2; 2017 1,7; 2018 2,5; 2019 2,7; 2020 2,6; 2021 3,8; 2022 12,5; 2023 7,6; 2024 4,2.
  En Stata: `ingreso_real = ingreso × factor del año / 12` (pesos mensuales de 2024).
- [ ] Corte de tamaño (mediana o terciles), después del `tab`.
- [x] Contenido de `25_descriptivas.do` (ver sección Descriptivas).
- [x] Mudanzas: ambas muestras, sin tasa de entrada al RSH.
- [ ] Presupuesto de la extracción (máximo 50 elementos).
- [ ] Fecha de la sesión RIS y de la solicitud de incorporación.

## Checklist de escritura — HECHO 06/11

Todos los archivos nuevos terminan en `_corregido` (también sus salidas en `$est`), para no confundirse con versiones anteriores.

- [x] `02_laboral_corregido.do` — corre primero; guarda `uv_tamano.dta`
- [x] `03_primera_etapa_corregido.do`
- [x] `01_fertilidad_corregido.do`
- [x] `25_descriptivas_corregido.do` (nuevo)
- [x] `08a_ef_mujer_empleo_corregido.do` (10 regresiones, horas)
- [x] `08b_ef_mujer_fert_corregido.do` (12 regresiones, horas)
- [x] `26_juntar_extraccion_corregido.do` (nuevo; junta 5 archivos de coeficientes, 65 V y 9 de descriptivas en 3 archivos)
- [x] `00_correr_corregido_stata1.do` (02 → 03 → 01 → 25 → 08a) y `00_correr_corregido_stata2.do` (08b), en paralelo; después `26` a mano
- [x] `extraccion_corregido.md`: lista de extracción con dimensiones y qué anotar de los logs
- [x] Revisión final 06/11: cada decisión aparece en algún do-file; la lista de V del `26` calza con los 65 `guardarV`

**Modelos:** `sa_w` (principal), `sa_w_bal`, `sa_w_grande` / `sa_w_chica`, `sa_mov` (mudanzas), `sa_w_h0/h1/h2` (fertilidad por hijos previos), `sa_indm`, `sa_indm_bal`, `sa_indm_h0/h1/h2`. En fertilidad, `sa_w` ahora es la muestra de 18–35 en 2014 (antes `sa_w_e14`).

**Pendiente:** Micaella revisa los do-files → pedir incorporación al RIS → correr → `26` → extracción.
