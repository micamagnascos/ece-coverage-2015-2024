# Resumen de resultados: extracción extra 23/11/2026 (última antes de la tesis)

Carpeta: `RIS/20261123`. Do-files 28–38 (`RIS/arreglos_20261121`). Se revisa bloque por bloque, despacio.
Para la presentación del jueves 26/11: primero entender, después decidir qué va al ppt.

---

## 1. Revisión general (24/11)

### 1.1 ¿Llegó todo?

| Archivo | Esperado | Llegó | Estado |
|---|---|---|---|
| `coefs_extra.csv` | 627 × 9 | 627 × 9 | OK |
| `V_extra.csv` | 584 × 16, 43 nombres | 584 × 16, 43 nombres | OK: **las 43 V calzan** con su modelo (raíz de la diagonal = ee) |
| `coefs_cs_extra.csv` | 52 × 6 | **56 × 6** | OK: su versión de csdid agrega `Pre_avg` (previsto). Ver 1.3 |
| `V_cs_extra.csv` | 52 × 15 | **56 × 16** | OK: las 4 V calzan |
| `desc_extra_todo.csv` | 1.599 × 36 | **1.640 × 36** | OK: 41 filas extra en `tend_pe_nivel_extra`. Ver 1.3 |
| Do-files 28–38 | 11 | 11 | 28–37 idénticos a los subidos; 38 mismo código (sin comentarios); 34 ver 1.3 |
| `apuntes.txt` | tablas de los logs | sí | faltan algunas (1.4) |

Sin NaN en b ni ee; ningún ee = 0 fuera de k = −1. Ventanas: k = −5 a 9 (mov18: −5 a 6), como se diseñó.

### 1.2 ¿Están todas las estimaciones pedidas?

| Do-file | Qué pedimos | Está |
|---|---|---|
| 28 todas las mujeres v60 18–49 | empleo, ingreso, meses, tuvo_hijo, n_hijos_menor5, ln_n_mujeres; llegadas/salidas sin 2015–17; balanceada (4); placebo nunca hijo menor de 5 (empleo, ingreso) | Sí (14 modelos) |
| 29 según empleo 2014 | tr14 ingreso + empleo, tr14 12 meses ingreso, notr14 empleo, EF mujer tr14 ingreso | Sí (5) |
| 30 orden de nacimiento | tuvo_1ro, tuvo_2do, tuvo_3mas; ya_tuvo_2do (madres con 1 hijo antes de 2014) | Sí (4) |
| 31 vecinas | matrícula, empleo, ingreso cuando la vecina pasa a tratada | Sí (3) |
| 32 robustez | A: llegadas/salidas sin 2015–17 (lab y fert); B: Callaway-Sant'Anna not-yet en las 319 tratadas (4 outcomes + `estat simple`) | Sí |
| 33 descriptivas | trab14, tendencia meses, nacimientos 18–35, población UV | Sí |
| 35 superficie | chicas/grandes × matrícula, empleo, ingreso, tuvo_hijo | Sí (8) |
| 36 primera etapa madres | % madres de la muestra laboral con algún hijo matriculado | Sí. **N = 46.427, 4.448 UV = empleo del 02** |
| 37 matrícula por nivel | sala cuna (0–2), jardín (3–4) | Sí (2) |
| 38 madres por nivel | % madres con hijo en sala cuna / en jardín | Sí. **N y UV = 36** |

319 UV tratadas en el 31 (base de cobertura nueva, la corregida).

### 1.3 Cosas distintas a lo esperado (ninguna afecta los coeficientes)

1. **Callaway-Sant'Anna: 14 términos por outcome** (`Pre_avg`, `Post_avg`, `Tm6`–`Tm2`, `Tp0`–`Tp6`) en vez de 13 (`Tm5`–`Tm1`). No hay `Tm1` porque con `long2` el año −1 es la referencia; aparece un `Tm6`. **Verificar al revisar el bloque CS** a qué año corresponde cada `Tm` en su versión de csdid (si `Tm6` es k = −6 o k = −5).
2. **`tend_pe_nivel_extra` tiene un tercer grupo, `nivel` vacío** (41 filas): niños con edad calendario (año − año de nacimiento) de 5 a 9 que vienen en la base de primera etapa. Según `tab edad matriculado`: edad 5 = 47,8% matriculado, 6–9 = 0%. **No entran a la estimación** (el 37 estima solo `if nivel == "salacuna"` / `"jardin"`). Implicancia de lectura: sala cuna + jardín no cubren a los de edad calendario 5, así que no tienen que sumar lo del `03`.
3. **34 del RIS:** el bloque del CAMBIO 11 quedó después de borrar `n_mujeres < 10`. No deja celdas chicas: `madres_sc`, `madres_jd`, `n_h02`, `n_h34` son siempre ≤ `n_mujeres`, así que igual se borran con la regla "< 10" del CAMBIO 12.

### 1.4 Anotaciones de los logs que faltan (no son esenciales)

- `log_orden`: `tab tuvo_hijo _merge` (lo cubre `count if tuvo_hijo == 1 & missing(hijos_antes)` = 0).
- `log_vecinas`: el segundo `tab _merge`.
- `log_robustez` A: `tab rel_t1_bin` (el csv ya muestra k = −5 a 6).
- `log_desc`: `gduplicates report` y `tab r1835` (la tabla `nac_1835` viene en el csv).
- `log_pe_nivel`: frecuencias de `tab edad` (solo vinieron % por fila) y `count if nivel == ""` (sabemos que no es 0, ver 1.3.2).
- `log_pe_madres_nivel`: `tab edad` y los dos `count if matric_...` (deberían ser 0).
- Cuántas celdas < 10 borró el `34`.

### 1.5 Mapa rápido de resultados (solo para orientarse; cada uno se revisa en su bloque)

Promedio **simple** de k = 0 a 6 (no es el criterio de la tabla principal, que pondera por observaciones tratadas y usa k = 0 a 9). ee con la V completa. Pre-tend. p = prueba conjunta k = −5 a −2.

| Bloque | Resultado | Media control | Post 0–6 | ee | Pre-tend. p |
|---|---|---|---|---|---|
| 36 madres | % con hijo matriculado | 16,8% | +1,41 pp | 0,24 | 0,83 |
| 38 madres | con hijo en sala cuna | 4,5% | +0,79 pp | 0,11 | 0,39 |
| 38 madres | con hijo en jardín | 12,8% | +0,77 pp | 0,20 | 0,99 |
| 37 niños | matrícula sala cuna | 15,5% | +2,64 pp | 0,31 | 0,50 |
| 37 niños | matrícula jardín | 58,3% | +3,73 pp | 0,57 | 0,74 |
| 28 todas | empleo | 54,6% | +0,44 pp | 0,24 | **0,04** |
| 28 todas | ingreso con ceros | 318.507 | +8.944 | 2.260 | 0,14 |
| 28 todas | meses | 4,96 | +0,07 | 0,03 | **0,008** |
| 28 todas | tuvo_hijo | 4,4% | −0,10 pp | 0,07 | 0,42 |
| 28 todas | ln n° mujeres | | +0,043 | 0,019 | 0,13 (pre −0,068) |
| 28 balanceada | empleo | 55,3% | +0,92 pp | 0,30 | 0,46 |
| 28 balanceada | ingreso | 344.729 | +8.845 | 3.362 | 0,68 |
| 28 placebo sin hijo menor de 5 | empleo | 54,8% | +0,15 pp | 0,28 | **0,03** |
| 28 placebo sin hijo menor de 5 | ingreso | 308.436 | **+6.894** | 2.577 | 0,21 |
| 29 trabajaban 2014 | empleo | 76,5% | +0,33 pp | 0,31 | 0,27 |
| 29 trabajaban 2014 | ingreso | 523.995 | +8.546 | 3.824 | 0,74 |
| 29 trabajaban 2014 (12 meses) | ingreso | 762.280 | +7.269 | 6.367 | 0,43 |
| 29 trabajaban 2014, EF mujer | ingreso | 522.851 | +4.405 | 3.197 | 0,08 |
| 29 no trabajaban 2014 | empleo | 29,5% | +0,46 pp | 0,39 | 0,43 |
| 30 orden | tuvo 1°/2°/3°+ | 2,0/2,3/1,5% | −0,04/−0,03/−0,04 pp | ~0,06 | 0,28/0,38/0,23 |
| 30 1 hijo pre-2014 | ya tuvo 2° (acumulado) | 42,8% | +0,66 pp | 0,28 | 0,86 |
| 31 vecinas | matrícula | 34,5% | +0,82 pp | 0,30 | 0,16 |
| 31 vecinas | empleo | 54,0% | +0,38 pp | 0,20 | 0,24 |
| 31 vecinas | ingreso | 323.569 | +7.309 | 2.219 | 0,17 |
| 32 A sin 2015–17 | llegadas/salidas (lab, fert, todas) | ~9–10% | entre −0,3 y +0,7 pp | ~0,55 | 0,67–0,80 |
| 35 UV chicas | matrícula / empleo / ingreso / tuvo_hijo | | +2,50 / +0,83 / +14.110 / −0,01 | | |
| 35 UV grandes | matrícula / empleo / ingreso / tuvo_hijo | | +4,35 / +0,46 / +1.860 / −0,33 | | tuvo_hijo 0,05 |

**Callaway-Sant'Anna not-yet (`estat simple`, 319 UV tratadas):** matrícula +3,40 pp (ee 0,76); empleo +1,67 pp (0,53); ingreso +10.218 (6.640, p = 0,12); tuvo_hijo −0,19 pp (0,23). En empleo, `Tm6`–`Tm4` ≈ −1,1 a −1,5 pp (`Pre_avg` −0,8 pp): revisar con cuidado.

Comparación con lo principal (16/11, mismo promedio simple 0–6): empleo madres +0,82 pp, ingreso +10.926, matrícula niños +3,06 pp.

### 1.6 Cosas para mirar con cuidado en los bloques

1. **LATE:** empleo (+0,82 pp) / primera etapa en madres (+1,41 pp) ≈ 0,58 → implicaría que 58 de cada 100 madres que matriculan "por el jardín" empiezan a trabajar formalmente. Muy alto → apunta a que el jardín actúa por más vías que la matrícula de sus hijos (falla la exclusión). Calcularlo con el criterio de la tabla principal.
2. **Escala 38 vs 37 (calza):** sala cuna 2,64 pp × ~28% de madres con hijo 0–2 ≈ 0,74 (38: 0,79); jardín 3,73 × ~22% ≈ 0,82 (38: 0,77).
3. **Placebo sin hijo menor de 5:** empleo nulo (bien), pero ingreso +6.900 significativo. Hay que pensar qué significa (por ejemplo, empleos en el propio jardín o cambios en la UV).
4. **Todas las mujeres:** empleo más chico que en madres y con pre-tendencia (p = 0,04); balanceada sí da +0,9 pp sin pre-tendencia.
5. **Trabajaban / no trabajaban en 2014:** ninguno de los dos grupos tiene un efecto claro en empleo, aunque en la muestra principal sí. Son solo mujeres presentes en 2014: el efecto principal podría venir de las que entran después.
6. **Vecinas:** efectos de ~1/4 del directo en matrícula. Si hay UV vecinas en el grupo control, el efecto principal estaría subestimado.
7. **Superficie:** UV grandes con más primera etapa pero sin efecto laboral. *(Corregido en el bloque 7: con el promedio ponderado k = 0–9, el empleo en grandes es +0,67, no significativo, pero **no distinto** del de chicas, +0,93; p de la diferencia = 0,65.)*
8. **CS empleo:** pre-coeficientes lejanos negativos.

**Orden propuesto para la revisión:** (a) primera etapa madres 36–38 + LATE; (b) todas las mujeres 28; (c) trabajaban 2014 29; (d) orden de nacimiento 30; (e) vecinas 31; (f) robustez 32 (CS + mudanzas); (g) superficie 35; descriptivas 33 a lo largo.

---

## 2. Bloque 1: primera etapa en las madres (36, 37, 38) y LATE (24/11)

> **Convención de edades (24/11):** siempre "**hijo menor de 5**" (= 0 a 4 años). `tiene_h04` del `36` y `n_hijos_menor5` del `02` miden lo mismo (2014, control: 224.601 vs 224.624 madres). Por nivel: sala cuna = menores de 3 (0–2), jardín = 3 y 4 años. "Años 0–4" en las tablas = años desde la apertura (k), no edades.

**Criterio (igual a la tabla principal del 16/11):** efecto promedio = coeficientes k = 0–9 ponderados por observaciones tratadas en cada k (madres-año de `desc_lab / cohorte_anio` para 36 y 38, que es la misma muestra; niños-año de `tend_pe_nivel_extra` para 37). Nivel previo = tratadas en k = −1. El script reproduce exactamente la tabla del 16/11 (empleo +0,97, ingreso +11.315, matrícula +3,01). Código: `analisis/promedios.py`, gráficos: `analisis/graficos_bloque1.py` → `graficos/`.

### 2.1 Qué mide cada uno

- **36 `tasa_madres_matric`:** de las madres de la muestra laboral (las mismas del empleo del `02`), qué % tiene **al menos un hijo matriculado** ese año. Si ese año no tiene hijo menor de 5, cuenta como 0 (no sale de la muestra). Por eso el nivel es bajo: en k = −1 solo el 52,7% de las madres tratadas tiene un hijo menor de 5.
- **38 `tasa_madres_sc` / `tasa_madres_jd`:** lo mismo, separando si el hijo matriculado tiene 0–2 (sala cuna) o 3–4 (jardín). Edad calendario.
- **37:** igual que el `03` (unidad = niño), pero separando niños de 0–2 y de 3–4.

### 2.2 Resultados

| Resultado | Nivel previo (k = −1) | Efecto k = 0–9 | ee | % | Años 0–4 | Años 5–9 | Pre p |
|---|---|---|---|---|---|---|---|
| **Madres con algún hijo matriculado (36)** | 17,7% | **+1,36 pp*** | 0,24 | +7,7% | +1,44 | +1,21 | 0,83 |
| Madres con hijo en sala cuna (38) | 4,3% | +0,74 pp*** | 0,11 | +17% | +0,80 | +0,63 | 0,39 |
| Madres con hijo en jardín (38) | 13,9% | +0,77 pp*** | 0,21 | +5,6% | +0,80 | +0,72 | 0,99 |
| Niños 0–2 matriculados (37) | 13,2% | +2,48 pp*** | 0,30 | +19% | +2,62 | +2,17 | 0,50 |
| Niños 3–4 matriculados (37) | 56,0% | +3,78 pp*** | 0,57 | +6,8% | +3,80 | +3,74 | 0,74 |
| *Ref. 16/11: niños menores de 5 (03)* | *31,7%* | *+3,01* | *0,37* | *+9,5%* | | | *0,81* |
| *Ref. 16/11: empleo madres (02)* | *54,8%* | *+0,97* | *0,27* | *+1,8%* | *+0,61* | *+1,57* | *0,15* |

Gráficos: `graficos/pe_madres.png`, `pe_madres_nivel.png`, `pe_ninos_nivel.png`, `empleo_vs_pe_madres.png`.

**Lectura**
1. **Primera etapa en las madres:** el jardín aumenta en 1,4 pp el % de madres con un hijo matriculado (de 17,7% a ~19%). Salta en el año 0, se mantiene ~1,5 pp hasta k = 5 y baja en k = 6–8. Sin pre-tendencias.
2. **Calza con el `03`:** 3,0 pp por niño × 53% de madres con hijo menor de 5 ≈ 1,6 pp; da algo menos (1,4) porque una madre con dos hijos cuenta una vez.
3. **Por nivel:** en puntos, el jardín sube más la matrícula de 3–4 (+3,8) que la de 0–2 (+2,5). En % de su nivel previo es al revés: **sala cuna +19%, jardín +7%**. En las madres, los dos niveles aportan lo mismo (+0,75 pp cada uno).
4. **Escala 37 → 38:** 2,48 × 31,6% de madres con hijo 0–2 = 0,78 (38: 0,74); 3,78 × 24,7% con hijo 3–4 = 0,93 (38: 0,77). Coherente.
5. **La caída en k = 6–8 viene de sala cuna** (k = 7: +1,7; k = 8–9: +0,6, no significativo). Jardín se mantiene. k altos = solo cohortes 2015–2017 observadas en 2022–2024 (post pandemia, menos nacimientos).

### 2.2b ¿La caída del final es porque hay menos madres con hijo chico? (pregunta de Micaella, 24/11)

**En buena parte sí.** Gráficos: `graficos/pct_hijo04_anio.png`, `pct_hijo04_k.png`, `pe_madres_reescalado.png` (código `analisis/graficos_hijo04.py`, fuente `tend_pe_madres_extra`).

- **% de madres de la muestra laboral con hijo menor de 5, por año:** 61% (2014) → 53% (2017) → 45% (2020) → 35% (2024). **Idéntico en tratadas y control** (diferencia ≤ 0,7 pp todos los años) → no lo causa el jardín (calza con fertilidad nula).
- **Por qué cae:** la muestra son mujeres con algún hijo menor de 5 en algún año 2014–2024, que entran el primer año en que aparecen y no salen. Con los años los hijos crecen y la madre sigue en la muestra; entran madres nuevas, pero cada vez menos (los nacimientos caen: `tuvo_hijo` 8,4% en 2014 → 3,4% en 2024).
- **Por k (solo tratadas):** 53% en k = −1 → 50% (k = 0) → 43% (k = 4) → 38% (k = 6) → 34% (k = 9).
- **Consecuencia:** el efecto está medido en pp de **todas** las madres. Si el jardín sube la matrícula en lo mismo para cada madre con hijo chico, el efecto en todas las madres se achica solo porque hay menos madres con hijo chico.
- **Reescalado (efecto_k / % con hijo menor de 5 en ese k; aproximación, trata el % como fijo):** k = 0: 2,6 pp; k = 1–6: entre 3,1 y 3,6 pp (plano); k = 7: 2,6; k = 8: 2,1; k = 9: 5,1 (IC enorme). → **Hasta k = 6 la caída se explica completa por la composición.** En k = 7–8 queda algo de caída que no se explica, pero con IC muy anchos (solo cohortes 2015–2017) y coincide con la caída de sala cuna por niño en el `37` (que no depende de este %).
- **Dato de calce:** reescalado, el efecto por madre con hijo chico (~3,3 pp) es casi igual al efecto por niño del `03` (+3,0 pp).
- **Para el LATE:** refuerza la explicación de persistencia: en años 5–9 hay menos madres con hijo chico (la primera etapa baja), pero el empleo sigue subiendo. Las madres cuyos hijos ya crecieron siguen trabajando.

### 2.3 LATE (pedido del profesor)

LATE = efecto en empleo / efecto en primera etapa, **con las mismas madres** (36 tiene N y UV iguales al 02).

| Ventana | Empleo (02) | Primera etapa (36) | LATE |
|---|---|---|---|
| k = 0–9 | 0,97 | 1,36 | **71 pp** (con el IC de la primera etapa: 53–109) |
| k = 0–4 | 0,61 | 1,44 | **42 pp** |
| k = 5–9 | 1,57 | 1,21 | **130 pp (imposible: > 100)** |

Ingreso: 11.315 / 0,0136 = 833 mil pesos al mes por madre "que matricula": más que el ingreso promedio de las que trabajan (461 mil en 2014). Imposible como efecto solo de la matrícula.

**Lectura (gráfico `empleo_vs_pe_madres.png`):** la matrícula salta de inmediato y se mantiene plana; el empleo parte en 0 y sube gradualmente, y desde k ≈ 6 supera a la primera etapa. El LATE supone que **todo** el efecto en empleo pasa por que la madre tenga un hijo matriculado **ese mismo año** (restricción de exclusión). El gráfico muestra que eso no puede ser cierto año a año. Dos explicaciones posibles (no se pueden separar con estos datos):
- **Persistencia:** la madre que empezó a trabajar mientras su hijo estaba en el jardín sigue trabajando cuando el hijo entra al colegio. La primera etapa mide "hijo matriculado hoy"; el empleo acumula. Esto no es un problema del diseño, pero el cociente año a año no es el LATE correcto.
- **Otros canales además de la matrícula de los propios hijos:** p. ej., empleos en el propio jardín o cambios en la UV (ver placebo del bloque 28: ingreso de mujeres sin hijos pequeños +6.900).

**Explicación con 1.000 madres (pregunta de Micaella, 24/11: ¿por qué sale tan grande?)**
- Sin jardín: 177 con hijo matriculado y 548 trabajando. Con jardín: +14 con hijo matriculado (1,36 pp) y +10 trabajando (0,97 pp).
- El LATE supone que las 10 que empiezan a trabajar están **dentro** de las 14 que matriculan "gracias al jardín" → 10 / 14 = 71%.
- **Por qué es demasiado:** de esas 14, muchas ya trabajaban antes (en la muestra trabaja ~55%). Si se parecen a la muestra, solo ~6 de las 14 podían *empezar* a trabajar. 10 > 6 → no cabe. Parte del aumento del empleo tiene que venir de madres que **no** están entre las 14 de ese año.
- **Quiénes pueden ser:** (1) madres que matricularon antes y siguen trabajando cuando el hijo ya pasó al colegio (persistencia; por eso en años 5–9 da 130%); (2) madres cuyo hijo ya estaba matriculado en otro lado y el jardín nuevo (más cerca, otro horario) les permite trabajar: no suman en la primera etapa porque ya tenían 1; (3) otras vías (empleos en el jardín, la UV). Los datos no permiten separar estas tres.
- El denominador es chico (14 de 1.000) y además incierto (IC: 9 a 18), así que el cociente se mueve mucho (53% a 109%).

**¿Lo infla el tamaño de las UV? ¿Usar la mediana? (pregunta de Micaella, 24/11)**
- Los efectos están en % (pp), no en número de madres: el tamaño de la UV no entra directo en el cociente. Las "1.000 madres" eran solo un ejemplo.
- Numerador (02) y denominador (36) usan **la misma muestra y los mismos pesos** (`n_mujeres`): una UV grande pesa lo mismo arriba y abajo. El cociente es el de "la madre promedio".
- Sun y Abraham entrega promedios, no medianas (una mediana del efecto necesitaría otro estimador, en el RIS). La alternativa real es **sin ponderar** (cada UV pesa igual = "la UV típica"); no existe para esta muestra.
- **Chequeo con lo que hay (16/11, por población sobre/bajo la mediana; primera etapa por niño porque el 36 no se separó por tamaño; pesos generales, aproximación):**

| | Empleo | Matrícula niños | Empleo / matrícula |
|---|---|---|---|
| Todas | +0,97 (0,27) | +3,01 (0,37) | 0,32 |
| UV grandes (225 tratadas) | +0,92 (0,28) | +2,83 (0,37) | 0,33 |
| UV chicas (74 tratadas) | +3,32 (1,17) | +7,09 (1,21) | 0,47 |

→ El total es prácticamente el de las UV grandes (ahí vive la mayoría de las madres) y el cociente es igual. En las chicas los dos efectos son más grandes y el cociente algo mayor, pero muy impreciso y pesa poco. **El tamaño no explica que el LATE salga grande.**
- Para el paper: primera etapa de madres por tamaño y versión sin ponderar.

**Qué se puede decir:** en los primeros 5 años, el cociente es 42 pp por madre que matricula; es muy alto y probablemente sobreestima el efecto de matricular, porque el empleo del año 5 en adelante deja claro que hay más que la matrícula del año. Para la tesis, conviene presentar primera etapa y efecto en empleo por separado y el LATE solo como cuenta, explicando por qué no se interpreta literalmente.

---

## 3. Bloque 2: todas las mujeres y placebo (do-file 28) (24/11)

### 3a. Empleo e ingreso: todas las mujeres y placebo

**Qué se estima (`28`):**
- **Todas:** mujeres v60 de **18 a 49 años cada año** (base de fertilidad del `09`), tengan o no hijos, que viven en UV sin jardín en 2014 (`muestra_t1`). Entran y salen según la edad. 1.892.504 mujeres. Mismo modelo que el `02` (Sun y Abraham, UV-año, ponderado por `n_mujeres`, controla edad promedio). Estimación "tipo Carneiro": efecto sobre todas las mujeres de la UV.
- **Placebo (`sinh5`):** solo las mujeres que **nunca** tienen un hijo menor de 5 en 2014–2024: no pueden usar el jardín para sus hijos. Son el **63% de las mujeres** (1.187.824) y el **55% de las mujer-años**. Incluye mujeres sin hijos, con hijos mayores y mujeres de 40–49. Si el jardín actúa solo por el cuidado infantil, el efecto debería ser **cero**.
- Nivel previo (tratadas, k = −1): todas: empleo 54,3%, ingreso 289.384; placebo: empleo 54,1%, ingreso 279.982. En 2014 trabajan igual las que tienen y las que nunca tienen hijo menor de 5 (54,9% vs 54,6%).

Pesos: mujeres tratadas por k de `tend_todas_extra` (por grupo). Gráficos: `graficos/placebo_empleo.png`, `placebo_ingreso.png`, `todas_empleo.png`, `todas_ingreso.png`.

| | Madres (02, 16/11) | Todas (28) | Placebo: nunca hijo menor de 5 (28) |
|---|---|---|---|
| **Empleo (pp)** | **+0,97*** (0,27) | +0,51** (0,25) | **+0,19** (0,29) |
| años 0–4 / 5–9 | +0,61 / +1,57 | +0,32 / +0,85 | +0,09 / +0,37 |
| Pre p (k ≤ −5 a −2) | 0,15 | **0,04** | **0,03** |
| Pre p (k = −4 a −2) | 0,58 | 0,92 | 0,55 |
| **Ingreso con ceros ($)** | **+11.315*** (2.783) | +8.942*** (2.316) | **+7.384*** (2.640) |
| años 0–4 / 5–9 | +6.978 / +18.751 | +5.503 / +14.960 | +3.572 / +13.790 |
| Pre p (k ≤ −5 a −2) / (−4 a −2) | 0,48 / 0,77 | 0,14 / 0,49 | 0,21 / 0,51 |

**Lectura**
1. **Empleo: el placebo pasa.** En las mujeres que no pueden usar el jardín el empleo **no se mueve** (+0,19, no significativo, sin rampa). El efecto en empleo es **propio de las madres** → apoya que el canal es el cuidado infantil.
2. **Todas = mezcla de madres y placebo.** ~45% madres × 0,97 + ~55% placebo × 0,19 ≈ 0,54 (estimado: 0,51). Calza.
3. **Ingreso: en el placebo también sube.** Las mujeres que nunca tienen hijo menor de 5 tienen +7,4 mil (2,6%), con una forma parecida a la de las madres (plano hasta k = 2, sube desde k = 3). Es ~2/3 del efecto en madres. Todas: 0,45 × 11,3 + 0,55 × 7,4 ≈ 9,2 mil (estimado: 8,9). Calza.
4. **Qué podría significar (hipótesis, NO conclusiones; decide Micaella):**
   - (a) Algo en las UV tratadas sube el ingreso promedio de todas las mujeres, no solo por el cuidado infantil (p. ej., cambios en quiénes viven ahí). Va en la misma dirección que el EF de mujer del 16/11 (siguiendo a la misma madre, el ingreso subía +1,3 mil, no significativo, vs +11,3 a nivel UV; el empleo sí se mantenía).
   - (b) El placebo no es "puro": mujeres de 40–49 pueden ser abuelas que cuidan nietos; otras pueden beneficiarse indirectamente.
   - (c) El EF de mujer está atenuado (~40% fuera de su UV fija en k altos) y es impreciso (IC aprox. −3 a +6 mil), así que no descarta un efecto en ingreso.
   - Con estos datos no se pueden separar. Pendiente de discutir.
5. **Pre-tendencias:** la prueba falla (p = 0,03–0,04) por el punto agrupado k ≤ −5 (empleo todas +1,3 pp; placebo +1,6 pp). Sin ese punto: p = 0,92 y 0,55. Mismo patrón que en madres (+0,9) y EF de mujer (+1,4). **No está decidido qué hacer con k ≤ −5: se muestra en todos los gráficos.**
   - **De dónde viene (datos crudos de `tend_todas_extra`, todas las mujeres; descriptivo, sin controles):** a k ≤ −5 solo aportan las cohortes 2019–2024 (84 UV), en los años 2014–2019. La cohorte **2022 (10 UV) pesa ~49%** del punto: entre 2014 y 2017 su brecha de empleo con el control era ~3,8 pp mayor que en 2021 (su k = −1), y baja gradualmente año a año. 2023 (8 UV, 16%): +3,6 pp. En cambio 2020 (7 UV): −5,5; 2021 (15 UV): −0,8; 2019: +0,2; 2024: −0,7. → No es "todas las cohortes tardías"; es sobre todo una cohorte chica cuya brecha venía bajando antes de la apertura.


> **Temas abiertos para conversar con los profes** (placebo de ingreso + EF de mujer; punto k ≤ −5 y cohorte 2022): ver `temas_para_profes.md`.

### 3b. Balanceada, meses, fertilidad, número de mujeres y mudanzas (24/11)

> **Las tres muestras (aclaración 24/11; todas v60 y en UV sin jardín en 2014):**
>
> | Muestra | Do-file | Quiénes | Edad | ¿Entran mujeres después de 2014? | Balanceada |
> |---|---|---|---|---|---|
> | **Laboral** | 02 | madres con algún hijo menor de 5 en 2014–2024 | **sin restricción** | **sí: 48%** (392 mil de 817 mil entran entre 2015 y 2024, desde su primer año en los datos) | madres de los 11 años |
> | **Fertilidad** | 01 | mujeres con o sin hijos | **18 a 35 en 2014** (cohorte fija) | solo por aparecer después en los datos | 18–35 en 2014, los 11 años |
> | **Todas** | 28 | mujeres con o sin hijos | **18 a 49 cada año** | **sí**: entran al cumplir 18 y salen al cumplir 50 | 18–39 en 2014, los 11 años |

Pesos: mujeres tratadas por k de `tend_todas_extra` (para la balanceada se usan los mismos: aproximación, no hay tendencias de la balanceada). Mudanzas: k = 0–6, pesos de cohortes 2018–2024. Todos los gráficos incluyen k ≤ −5.

**Balanceada (`sa_w_bal_todas`):** mujeres que están los 11 años en la muestra (v60, 18–39 en 2014, siempre en UV sin jardín en 2014; pueden cambiarse entre esas UV). 370.862 mujeres (19,6%). Sin covariables (igual que la balanceada del 02).

| | Todas | Balanceada | Madres (02, 16/11) |
|---|---|---|---|
| Empleo (pp) | +0,51** (0,25) | **+1,02*** (0,30)** | +0,97*** (0,27) |
| Ingreso ($) | +8.942*** | +8.132** (3.800) | +11.315*** |
| Meses (todas) | +0,077*** (0,026) | +0,098*** (0,031) | +0,107*** (0,027) |
| Pre p con / sin k ≤ −5 (empleo) | 0,04 / 0,92 | 0,46 / 0,99 | 0,15 / 0,58 |

Gráfico: `graficos/todas_bal_empleo.png`.
- La balanceada da el doble que todas, parecido a las madres, con la misma rampa (+2,1 pp en k = 9) y sin pre-tendencias. No se puede saber con estos datos si es por quiénes son (edades de tener hijos chicos durante todo el período) o porque el grupo no cambia en el tiempo. No hay placebo balanceado.
- **Meses:** +0,08 meses al año en todas (nivel previo 4,81; +1,6%), +0,10 en la balanceada. Va en la misma dirección que el empleo. La pre-tendencia de todas falla con k ≤ −5 (p = 0,008), no sin él (p = 0,24).

**Fertilidad (`tuvo_hijo` = tuvo un hijo ese año):** gráfico `graficos/todas_fertilidad.png`.

| | Nivel previo | Efecto k = 0–9 | ee | p | Años 5–9 |
|---|---|---|---|---|---|
| Todas (28) | 5,0% | −0,13 pp | 0,076 | 0,08 | −0,23 (0,10) |
| Balanceada (28) | | −0,15 pp | 0,12 | 0,22 | −0,24 (0,15) |
| Muestra de fertilidad (01, 16/11) | | −0,15 pp | 0,12 | 0,19 | −0,29 (0,15) |
| Hijos menores de 5 por mujer (28) | 0,25 | −0,002 | 0,002 | 0,46 | |

- Las tres versiones dan lo mismo: cerca de cero en los primeros años y algo negativo en años 5–9 (−0,2 a −0,3 pp sobre ~5%), significativo solo en todas en 5–9. Sin pre-tendencias.
- El número de hijos menores de 5 por mujer no cambia → la composición de la UV en hijos chicos no cambia con el jardín.

**Número de mujeres en la UV (`ln_n_mujeres`, sin ponderar):** gráfico `graficos/todas_n_mujeres.png`.
- Coeficientes (todas; el coeficiente es una diferencia en log, pasada a % exacto con e^b − 1; el gráfico también): ≤−5: −14,6% · −4: −6,3% · −3: −3,4% · −2: −1,4% · 0: +0,4% · 1: +1,8% · 2: +2,3% · 3: +7,3% · 4–6: ~+6% · 7: +2,7% · 8–9: −1 a −4% (ee grandes).
- Lo mismo con madres (16/11). **Las UV tratadas ganan mujeres respecto del control de forma continua desde antes de la apertura** (pre p = 0,13; sin k ≤ −5: 0,08) y siguen hasta k ≈ 3–6.
- Descripción, no conclusión: es una tendencia que viene de antes, no un salto en la apertura.

**Mudanzas sin cohortes 2015–2017 (`sa_mov18_todas`, `mueve24` existe desde 2017):** gráfico `graficos/todas_mudanzas.png`.

| | Nivel control | Efecto k = 0–6 | ee | Pre p |
|---|---|---|---|---|
| Llegadas (todas) | 9,4% | −0,12 pp | 0,59 | 0,73 |
| Salidas (todas) | 9,0% | +0,80 pp | 0,61 | 0,78 |
| Llegadas / salidas, madres lab (32 A) | 10,5% / 10,1% | −0,31 / +0,81 | 0,64 / 0,59 | 0,78 / 0,67 |
| Llegadas / salidas, fert (32 A) | 9,9% / 9,5% | −0,12 / +0,73 | 0,61 / 0,58 | 0,68 / 0,80 |

- **La apertura no cambia cuántas mujeres llegan ni cuántas se van** (todas, madres y fertilidad; cohortes 2018–2024). Los intervalos son anchos (±1,2 pp sobre ~10%).
- Pendiente para conversar: cómo calza que el número de mujeres crezca con tasas de llegada/salida sin cambio (son cohortes distintas: el número usa todas las cohortes; las tasas, solo 2018–2024). Relacionado con la hipótesis (a) del placebo de ingreso → anotado en `temas_para_profes.md`.

**Preguntas de Micaella sobre 3b (24/11)**
1. *¿Por qué la balanceada da más, si en las madres daba menos?* En las madres (16/11) la balanceada daba **más en empleo** (+1,19 vs +0,97) y **menos en ingreso** (+8,7 mil vs +11,3 mil). Aquí pasa lo mismo: empleo +1,02 vs +0,51; ingreso +8,1 vs +8,9 mil. El patrón se repite en las dos muestras. Por qué, no lo sabemos; posibilidades: la balanceada no tiene entradas y salidas de mujeres (por edad o por entrar al RSH) que diluyan el efecto, o son mujeres en edad de tener hijos chicos todo el período.
2. *Número de mujeres: ¿cómo puede afectar?* Los resultados son promedios de la UV. Si la UV gana mujeres nuevas y estas son distintas (edad, educación, ingreso), el promedio cambia aunque ninguna mujer cambie. Hechos que ayudan a acotarlo: (i) el empleo está plano antes de la apertura (k = −4 a −2) aunque el número de mujeres ya crecía → ese crecimiento no movía el empleo promedio; (ii) en empleo, la balanceada y el EF de mujer (grupos fijos) dan el mismo efecto; (iii) en ingreso, el EF de mujer no lo confirma. Origen del crecimiento: no lo sabemos (barrios que crecen, inscripción en el RSH que se expande desde 2016, etc.). Pendiente.
3. *Si las tratadas ganaban mujeres, ¿no debería ser significativo el efecto en llegadas?* No necesariamente. Si las tratadas tienen **siempre** algo más de llegadas que el control (antes y después), eso es una diferencia de nivel que absorbe el EF de UV → coeficiente 0. Una tasa de llegada un poco mayor todos los años produce justamente un **número** de mujeres que crece de forma continua (como en el gráfico). El 16/11 ya se vio que las tratadas se mudan +0,5–0,9 pp más en 2017–2019. Lo que dice el coeficiente nulo es que **la apertura no cambia** las llegadas ni las salidas; el crecimiento viene de antes y no se puede atribuir al jardín. Ojo: las tasas solo usan cohortes 2018–2024 y la variable existe desde 2017; el número usa todas.

---

## 4. Bloque 3: madres según si trabajaban en 2014 (do-file 29) (24/11)

**Pregunta:** ¿cambia el ingreso de las madres que **ya trabajaban antes** de la apertura? Definir el grupo con 2014 es válido porque 2014 es anterior a toda apertura (cohortes 2015+): el jardín no pudo afectar quién trabajaba en 2014. No condiciona en trabajar después (regla de los profes): el ingreso es **con ceros** (si deja de trabajar, cuenta 0).

**Quiénes:** solo madres de la muestra laboral que **están en 2014** (424.580; sin las que entran después). Grupos fijos para cada madre:

| Grupo | Madres | Empleo 2014 → 2024 | Nivel previo tratadas (k = −1): empleo / ingreso |
|---|---|---|---|
| Trabajaban en 2014 (`tr14`) | 234.961 (55%) | 100% → 69% | 79,9% / 498.714 |
| ... los 12 meses de 2014 (`tr14m12`) | 105.022 (25%) | 100% → 76% | 89,7% / 753.583 |
| No trabajaban en 2014 (`notr14`) | 189.619 (45%) | 0% → 40% | 24,7% / 84.388 |

Tratadas y control parecidas: trabajaba en 2014 el 56,6% de las tratadas y el 54,9% de las control. El empleo de cada grupo cambia mucho por construcción (las que trabajaban solo pueden bajar; las que no, solo subir), pero igual en tratadas y control: lo absorben los EF de año.

Pesos: madres tratadas por k de `desc_trab14_extra` (por grupo; EF de mujer con los pesos de `tr14`, aproximación). Gráficos: `graficos/trab14_empleo.png`, `trab14_ingreso.png`.

| Resultado | Efecto k = 0–9 | ee | p | Años 0–4 | Años 5–9 | Pre p (con / sin k ≤ −5) |
|---|---|---|---|---|---|---|
| **Trabajaban 2014: ingreso con ceros** | **+7.269** (+1,5%) | 3.640 | **0,046** | +5.793 | +10.570 | 0,74 / 0,96 |
| Trabajaban 2014: empleo | +0,30 pp | 0,32 | 0,34 | +0,16 | +0,63 | 0,27 / 0,21 |
| Trabajaban los 12 meses: ingreso | +5.126 | 5.790 | 0,38 | +5.444 | +4.425 | 0,43 / 0,65 |
| No trabajaban 2014: empleo | +0,35 pp | 0,39 | 0,37 | +0,22 | +0,61 | 0,43 / 0,35 |
| Trabajaban 2014, **EF de mujer**: ingreso | +3.091 | 3.280 | 0,35 | +4.412 (p ≈ 0,09) | +140 | **0,08** / 0,69 |
| *Ref.: todas las madres (02): empleo* | *+0,97* | *0,27* | | *+0,61* | *+1,57* | *0,15 / 0,58* |
| *Ref.: todas las madres (02): ingreso* | *+11.315* | *2.783* | | | | |

Coeficientes por k:
- Ingreso `tr14` (EF de UV): k = 3–7 entre +10 y +16 mil; k = 8–9 negativos e imprecisos (−4 y −15 mil; solo cohortes 2015–2016).
- EF de mujer: k = 0–4 entre +2,5 y +6,7 mil; k = 8–9 −12 y −31 mil (lo mismo que en el 08a del 16/11). k ≤ −5 = +17 mil (por eso la pre p = 0,08 con él).
- Empleo `notr14`: k = 4–5 +1,2 y +1,3 pp (significativos solos); el resto cerca de 0.

**Lectura (solo lo que dicen los coeficientes)**
1. **Ingreso de las que ya trabajaban:** a nivel UV sube +7,3 mil (p = 0,046), con rampa desde k = 3. Con EF de mujer es más chico (+3,1 mil) y no significativo; en los primeros 5 años +4,4 mil (p ≈ 0,09). Las que trabajaban los 12 meses: +5,1 mil, no significativo. Es el mismo patrón que el ingreso de todas las madres el 16/11 (UV sí, EF de mujer más débil) → va al tema 1 de `temas_para_profes.md`.
2. **Empleo:** en las madres que están en 2014, ni las que trabajaban (+0,30) ni las que no (+0,35) tienen un efecto significativo. Las dos son ~1/3 del efecto de todas las madres (+0,97), con errores parecidos (0,32–0,39 vs 0,27): los puntos son de verdad más chicos, no solo más imprecisos.
3. **Por qué podría ser (hipótesis, no medidas):** (a) estas madres ya estaban en 2014, así que cuando abre el jardín muchos de sus hijos ya pasaron los 5 años (bloque 1: el % con hijo menor de 5 cae rápido); las que entran después llegan con hijos chicos; (b) el efecto principal podría venir más de las madres que entran después de 2014 (48% de la muestra), lo que conecta con el pendiente urgente de las entradas. No se puede separar con estos datos.

**Preguntas de Micaella sobre el bloque 3 (24/11)**
1. *¿No es obvio que las que ya trabajaban no tengan efecto en empleo?* No del todo. El resultado es el empleo de los años siguientes, y las que trabajaban en 2014 pueden dejar de trabajar (su empleo baja de 100% a 69% en 2024, por ejemplo al tener otro hijo). El jardín podría ayudarlas a **no salir** (retención). El +0,30 no significativo dice que eso no se ve. Donde sí se esperaba más es en las que **no** trabajaban (entrar a trabajar): +0,35, más chico que el efecto principal. Eso es lo llamativo.
2. *¿Qué pasa de k = 6 en adelante?* Los k altos solo los aportan las cohortes tempranas: k = 9 = **solo la cohorte 2015** (49 UV, en 2024); k = 8 = 2015 y 2016 (~50/50); k = 7 = 2015, 2016 y 2017. Datos crudos (`desc_trab14_extra`, brecha tratada − control respecto de k = −1):
   - **Cohorte 2015: por debajo del control desde el primer año**, en los dos grupos: empleo −0,5 a −1,5 pp, ingreso −5 a −29 mil (trabajaban), −1 a −11 mil (no trabajaban).
   - Cohortes 2016–2018: brechas positivas que crecen (2018, trabajaban: ingreso +29 a +36 mil en 2022–2024; 2017: +32 a +35 mil).
   - → La caída de k = 8–9 es la cohorte 2015, no que el efecto se apague. Intervalos muy anchos.
   - Además, en la cohorte 2015 el k = −1 es **2014, el año que define los grupos** (empleo 100% o 0% por construcción en tratadas y control): no tiene años previos para revisar pre-tendencias.
   - Recordar: la cohorte 2015 ya tuvo el problema de las fechas por defecto de JUNJI (01/03/2015), arreglado con los paneles de transparencia (447 → 319 tratadas). Que todavía se comporte distinto es una posibilidad, no algo medido.
   - Lo mismo se vio el 16/11: EF de mujer, ingreso k = 8–9 = −11 / −29 mil (solo cohortes 2015–2016).
3. *¿Cómo se vería "siguen trabajando"? ¿Y el momento en que tienen hijos?* Gráfico `graficos/trab14_niveles.png` (crudo, por año calendario; mezcla cohortes antes y después de abrir). Las que trabajaban: 100% (2014) → 73% (2019) → 68% (2024), igual en tratadas y control. Si el jardín ayudara a no salir, después de la apertura las tratadas caerían **menos** que las control (coeficiente positivo). El evento es la apertura, no tener un hijo: cada madre tiene hijos en momentos distintos respecto de la apertura. El jardín solo puede ayudar a las que tienen un hijo menor de 5 cuando ya está abierto; el coeficiente promedia a todas (las que no tienen hijo chico en ese momento aportan ~0) → se diluye. No hay datos de este grupo separados por el momento en que tuvieron hijos.
4. *No trabajaban: gráfico solo* `graficos/notr14_empleo.png`. Coeficientes: k = 0: −0,26 · 1: +0,18 · 2: +0,11 · 3: +0,14 · **4: +1,16 · 5: +1,31** (significativos) · 6: +0,55 · 7: +0,92 · 8: −0,32 · 9: −1,97. Promedio +0,35 (no significativo). Crudo: 0% → 35% (2019) → 40% (2024), igual en ambos grupos; desde 2020 las tratadas quedan +0,7 a +1,5 pp arriba.
5. *¿Qué resta hace k = 9?* Solo la cohorte 2015 vs control, cambio entre 2014 (k = −1) y 2024. Crudo, trabajaban: empleo cohorte 2015 100 → 68,2 (−31,8) vs control 100 → 68,4 (−31,6) → **−0,2 pp**; ingreso 470 → 611 mil (+141) vs 461 → 616 mil (+155) → **−13,5 mil** (estimado −15 mil). No trabajaban: empleo 0 → 38,1 vs 0 → 39,9 → −1,8 pp (estimado −2,0). → Ese punto es "cuánto cambió la cohorte 2015 en 10 años menos cuánto cambió el control". Es una sola cohorte, con una sola comparación y sin años previos.

**Conclusión del bloque 3 (24/11)**
- **¿Las que ya trabajaban ganan más con el jardín?** Solo en parte: todos los puntos son positivos, pero la evidencia no es firme.
  - Nivel UV: +7.269 (IC 95%: +134 a +14.404; p = 0,046). EF de mujer: +3.091 (IC: −3.338 a +9.520; p = 0,35).
  - **Años 0–4: UV +5.793 (p ≈ 0,07) y EF de mujer +4.412 (p ≈ 0,09): casi iguales (~+1%).** La diferencia está en los años 5–9 (UV +10.570; EF de mujer +140), donde el EF de mujer está atenuado (~40% fuera de su UV fija) y entran los k = 8–9 de la cohorte 2015. Los IC se traslapan.
  - Frase posible: *"Entre las madres que ya trabajaban antes de la apertura, el ingreso con ceros aumenta en torno a 4 a 7 mil pesos mensuales (1 a 1,5%), pero la estimación es imprecisa: es significativa solo a nivel UV y, siguiendo a la misma madre, el efecto es positivo en los primeros años pero no significativo."*
- **Empleo de las madres de 2014:** sin efecto claro en ninguno de los dos grupos (~+0,3 pp), más chico que el principal.
- **Lo que no responde:** si las mismas mujeres salen del trabajo al tener hijos y vuelven. Ni el nivel UV (promedio de quienes viven en la UV cada año) ni el EF de mujer (misma mujer, UV fija, empleo de cada año) conectan el empleo con el momento del nacimiento. Haría falta otro diseño (alrededor del nacimiento, con o sin jardín abierto); no estimado.
- Mismo patrón que el ingreso de todas las madres el 16/11 (UV +11,3 mil vs EF de mujer +1,3 mil), pero aquí la brecha es menor y en los primeros años casi desaparece.

**Más preguntas de Micaella sobre el bloque 3 (24/11)**
6. *"¿Cuáles son las conclusiones de esta sección? Todo esto lo hice para saber si las que ya trabajaban de antes ganan más con el jardín. ¿Con esto puedo responder eso?"* → Ver "Conclusión del bloque 3" arriba: solo en parte (puntos positivos; significativo solo a nivel UV; en años 0–4 los dos métodos dan ~+1%).
7. *"Esto igual no me dice si las mismas mujeres siguieron trabajando entremedio o dejaron de trabajar si tuvieron hijos. ¿Cómo se compara esto con el efecto fijo mujer?"* →
   - **PUNTO CLAVE (Micaella): ninguno de los dos métodos conecta el empleo con el momento en que la madre tuvo hijos.**
   - Nivel UV: promedio de las madres del grupo que viven en la UV cada año. El grupo es fijo (solo madres de 2014, sin entradas nuevas), pero las madres se mudan y a veces faltan años: no sigue a cada mujer.
   - EF de mujer: la misma madre, fija en su UV de origen, antes vs después de la apertura, contra madres de UV control. Saca mudanzas y composición, pero solo ve el empleo e ingreso de cada año: no sabe si salió al tener un hijo y volvió.
   - Haría falta otro diseño (madres alrededor del nacimiento de un hijo, con y sin jardín abierto). No está estimado.
8. *"¿Estimamos efecto fijo mujer para esto?"* → **Solo para el ingreso de las que trabajaban en 2014** (`sa_indm_tr14`, UV fija como el 08a). No para el empleo de ningún grupo, ni para las de 12 meses. Se decidió así el 22/11 porque es una regresión lenta (2,5 millones de mujer-años) y la pregunta era el ingreso.

**Gráficos del bloque 3 (con título):** `trab14_niveles.png` (crudos), `trab14_empleo.png`, `notr14_empleo.png`, `trab14_ingreso.png` (EF de UV vs EF de mujer).

---

## 5. Bloque 4: orden de nacimiento (do-file 30) (24/11)

**Muestra:** la de fertilidad (`01`): mujeres v60 de **18 a 35 años en 2014**, con o sin hijos, en UV sin jardín en 2014. Mismo modelo que `tuvo_hijo` (UV-año, ponderado, controla edad promedio). Pesos: `tend_orden_extra`.

**Qué mide:**
- **Flujos** (denominador = todas las mujeres): `tuvo_1ro`, `tuvo_2do`, `tuvo_3mas` = 1 si **ese año** tuvo su 1°, 2° o 3°+ hijo. Suman exactamente `tuvo_hijo` (log: `tab suma tuvo_hijo` cuadra; 0 nacimientos sin orden). El orden sale de la base de hijos (todos los años), no de `hijos_total`.
- **Acumulado** (`ya_tuvo_2do`): solo mujeres con **exactamente 1 hijo antes de 2014** (286.201 mujeres, 28%). Vale 0 hasta el año en que nace su 2° hijo y 1 desde ahí. En la muestra sube de 10% (2014) a 61% (2024).

**Niveles:** nacimientos por cada 100 mujeres, tratadas en k = −1: 1° = 2,50 · 2° = 2,76 · 3°+ = 1,77. Todos caen fuerte con los años (1°: 3,6 → 1,0; 2°: 3,2 → 1,3; 3°+: 1,7 → 1,1): la cohorte envejece (18–35 → 28–45) y cae la natalidad.

Gráficos: `graficos/orden_flujos.png`, `graficos/orden_2do_acumulado.png`.

| Resultado | Efecto k = 0–9 (pp) | ee | p | Años 0–4 | Años 5–9 | Pre p (con / sin k ≤ −5) |
|---|---|---|---|---|---|---|
| Tuvo su 1° hijo | −0,07 | 0,07 | 0,35 | −0,03 | −0,13 | 0,28 / 0,74 |
| Tuvo su 2° hijo | −0,03 | 0,07 | 0,67 | +0,00 | −0,09 | 0,38 / 0,69 |
| Tuvo su 3°+ hijo | −0,06 | 0,05 | 0,28 | −0,05 | −0,08 | 0,23 / 0,13 |
| *Suma = tuvo_hijo (01)* | *−0,15* | *0,12* | *0,19* | *−0,07* | *−0,29 (p = 0,045)* | *0,25 / 0,20* |
| **Ya tuvo su 2° hijo (1 hijo antes de 2014)** | **+0,69** | 0,30 | **0,02** | +0,72 | +0,65 | 0,86 / 0,78 |

**Lectura**
1. **Por orden, nada:** el jardín no cambia el primer, el segundo ni el tercer hijo. Los tres son chicos (≤ 0,07 pp sobre 1,8–2,8%), negativos y no significativos. La leve baja de `tuvo_hijo` en años 5–9 se reparte entre los tres; en k = 8 el primer hijo da −0,40 (significativo), pero k = 8–9 son solo las cohortes 2015–2016.
2. **El acumulado del 2° hijo sube (+0,69 pp, p = 0,02) pero NO calza con los nacimientos.** En las mismas mujeres (1 hijo antes de 2014), el efecto en "tuvo un hijo ese año" (flujo, `sa_w_h1` del 16/11) no sube. El acumulado debería ser la suma de los flujos:

| | k = 0 | hasta k = 2 | hasta k = 4 | hasta k = 7 | hasta k = 9 |
|---|---|---|---|---|---|
| Suma del flujo (cualquier hijo; incluye 3°+) | +0,16 (0,25) | +0,21 (0,60) | −0,00 (0,99) | −0,63 (1,68) | −1,15 (2,20) |
| Ya tuvo el 2° (acumulado) | **+0,55 (0,21)** | +0,80 (0,32) | +0,81 (0,38) | +0,55 (0,62) | +1,70 (0,90) |

   - El acumulado salta +0,55 en k = 0. En una variable que va sumando, eso necesitaría un pico de segundos hijos justo ese año, y el flujo no lo muestra (+0,16, no significativo).
   - El flujo incluye también 3°+ hijos, así que si hubiera más segundos hijos, la suma del flujo tendría que ser **mayor** que el acumulado, no menor.
   - Es el mismo problema de `nac_acum` y `es_madre` (16/11, sección 5.2): las variables acumuladas a nivel UV mezclan el efecto con diferencias de nivel y con quiénes viven en la UV (un stock que cada mujer trae). Por eso se decidió usar flujos (`tuvo_hijo`) como principal.
   - **No se puede leer como "el jardín aumenta los segundos hijos".** Micaella ya había dicho el 22/11 que esta variable "hay que meditarla".

**Preguntas y decisiones de Micaella sobre el bloque 4 (24/11)**
1. *"Para mi tesis me interesa la de orden de hijos, muestra como que investigué más."* → **Decisión: los flujos por orden (1°, 2°, 3°+) van a la tesis.** El acumulado del 2° hijo no va como evidencia de efecto (o solo con la explicación de 5.2 del 16/11 y de abajo).
2. *"Anota el problema de las variables acumuladas."* → Anotado en `temas_para_profes.md`, sección 9.
3. *"Igual es raro que las pre trends sean tan clean."* →
   - Sí, es raro, y ayuda a entender qué pasa. Si el problema fuera solo el de `nac_acum` (tratadas con un poco más o menos nacimientos **siempre**), esa diferencia se acumularía también **antes** de la apertura y se vería como pre-tendencia. No se ve (p = 0,86).
   - Lo que se ve es un **salto justo en k = 0** en una variable acumulada, sin salto en los nacimientos de ese año. Entonces lo que cambia en la apertura no son los nacimientos, sino **quiénes están en la UV o en la muestra**.
   - **Pista (datos crudos, `cohorte_anio` del 16/11; sin controles ni errores estándar):** % de mujeres que **entra a la muestra** ese año, tratadas − control, por k:

| k | −5 | −4 | −3 | −2 | −1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Fertilidad (pp) | −0,31 | 0,00 | +0,20 | +0,22 | −0,11 | **+0,70** | **+0,65** | **+1,35** | **+0,70** | −0,39 | **+1,39** | +0,26 |
| Laboral (pp) | −0,36 | −0,31 | +0,04 | +0,24 | +0,14 | **+0,50** | **+0,63** | **+1,06** | **+1,01** | −0,27 | **+1,65** | +0,64 |

   - En bruto, antes de la apertura las entradas son parecidas (~0) y después son algo mayores en las tratadas (+0,5 a +1,4 pp por año). Ver la aclaración de abajo: no es una estimación.
   - Hipótesis (no medida): al abrir el jardín, familias que antes no estaban en el RSH se inscriben (o llegan a la UV). Una mujer que entra y ya tenía su 2° hijo sube el acumulado sin que nazca nadie. Las tasas de mudanza (llegadas) no cambian con la apertura (bloque 2b), así que serían sobre todo **inscripciones nuevas**, no mudanzas.
   - Ojo: es crudo, mezcla años (incluye 2022 en algunos k) y no tiene errores estándar. Puede afectar a **todos** los resultados medidos como promedio de la UV (composición después de la apertura). → Agregado al pendiente urgente.
   - **ACLARACIÓN (24/11, después de la pregunta de Micaella):** esta tabla es cruda y **no es una estimación**. Lo que sí está estimado: (i) el número de mujeres en las UV tratadas **ya venía creciendo antes** y la apertura no lo cambia (ni salto ni aceleración: ~2% por año antes y después); (ii) la apertura **no cambia las llegadas ni las salidas**. La tabla cruda no cuadra bien con (i): antes de la apertura las entradas son iguales y aun así el número crece más en las tratadas, así que no se puede usar para sacar conclusiones. **El salto del acumulado del 2° hijo queda SIN explicar**; la entrada de mujeres nuevas es solo una posibilidad a revisar.
4. *"¿Y no puede ser que hayan tenido su segundo hijo antes de la apertura? No entiendo bien el gráfico."* →
   - El coeficiente en k = **cambio desde k = −1** en el % que ya tuvo su 2° hijo, tratadas menos control. Ejemplo: tratadas 30% (k = −1) → 35% (k = 0) = +5; control 30% → 34% = +4 → coeficiente k = 0 = +1 pp.
   - Una mujer que tuvo su 2° hijo **antes** de la apertura y ya vivía en la UV vale 1 en k = −1 y en todos los años siguientes: **no cambia, no mueve el coeficiente** (se descuenta al comparar con k = −1).
   - El coeficiente solo sube si (a) más mujeres tienen su 2° hijo **desde** la apertura (eso se vería en el flujo, y no se ve), o (b) **aparecen** en la UV tratada, después de la apertura, mujeres que ya lo habían tenido antes (mudanza o entrada a la muestra). La (b) es la idea de Micaella aplicada a la composición: posible, no demostrada.
   - Lectura del gráfico: en el año 0, el aumento del acumulado (azul, +0,55) debería ser igual al flujo de ese año (naranjo, +0,16); en k = 2, el azul (+0,80) debería ser la suma de los naranjos 0–2 (+0,21). No calzan.
5. *"¿Y además el efecto es mega chico o no?"* → Sí: +0,69 pp sobre ~435. *"¿Y además el efecto es mega chico o no?"* → Sí: +0,69 pp sobre ~43% (media control 42,85%) = **+1,6%**. Aunque fuera real, sería chico. Los flujos por orden también: 0,03–0,07 pp sobre 1,8–2,8 nacimientos por 100 mujeres al año.

---

## 6. Bloque 5: UV vecinas (do-file 31) (24/11)

**Pregunta:** cuando abre un jardín en una UV, ¿cambia algo en las UV **pegadas** que no tienen jardín?

**Diseño (`31`):**
- **Muestra:** solo UV **nunca tratadas** (sin jardín en 2014 y sin apertura propia, `g1 = 0`).
- **"Tratamiento":** el primer año en que **alguna UV pegada** recibe su primer jardín (se vuelve tratada) = `g1_vec`. Vecindad = comparten borde (`pares_vecinas_uv.dta`, 39.896 pares, solo geografía).
- **Control:** UV nunca tratadas **sin ninguna vecina tratada** (`g1_vec = 0`).
- Mismo modelo que el 03 (matrícula, ponderado por niños) y el 02 (empleo e ingreso, ponderado por madres, controla edad).
- Log: 319 UV tratadas (base de cobertura nueva ✔). En 2016: 2.930 UV sin vecina tratada (78%) y 844 con alguna (22%): 177 (2015), 130 (2016), 183 (2017), 135 (2018), 115 (2019), 23–34 (2020–2021), 13–19 (2022–2024). 230 UV-año sin vecinas (quedan como control).
- **Cuántos viven en una UV control con vecina tratada:** ~27% de los niños y de las madres de las UV control (2014–2024).

### 6a. Cómo se definen tratadas y control en esta estimación (pedido de Micaella, 24/11)

**Paso a paso:**
1. Se parte de todas las UV de la RM **sin jardín en 2014** (`muestra_t1`).
2. **Se sacan las 319 UV que reciben un jardín** entre 2015 y 2024 (las tratadas del estudio principal). Quedan solo las UV **nunca tratadas** (`g1 = 0`).
3. Para cada UV que queda, se miran sus UV **pegadas** (comparten borde). Si alguna de ellas es una de las 319, la UV es **"vecina tratada"**, y su "año de apertura" (`g1_vec`) es el **primer** año en que alguna vecina recibe su jardín.
4. Si ninguna UV pegada recibe jardín, la UV es **control** (`g1_vec = 0`).

```
 [UV con jardín nuevo en 2017] —borde— [UV A, sin jardín]   → A es "vecina tratada", g1_vec = 2017
                                       [UV B, sin jardín, sin vecinas con jardín] → B es control
 (la UV con jardín NO está en esta estimación)
```

**Ojo:**
- Una UV que tiene **varias** vecinas con jardín queda con el año de la **primera**.
- Las UV que **ya tenían jardín en 2014** no están en ninguna parte (ni como vecinas tratadas ni como control), y que una UV tenga una vecina con jardín en 2014 no cuenta.
- La comparación es entre UV sin jardín propio: las vecinas tratadas y las control se diferencian solo en si les abren un jardín al lado.

**¿Y si una UV es vecina de dos tratadas? (pregunta de Micaella, 24/11)** El 31 usa `gcollapse (min) g1_vec = anio_abre`: cuenta el **primer** año en que alguna vecina recibe jardín; la segunda apertura no cambia nada (la UV ya está "tratada"). Conteo local (`pares_vecinas_uv.dta` + `base_cobertura_cp.dta`; 931 UV nunca tratadas con alguna vecina tratada, 920 con datos en el RIS): **1 vecina tratada: 806 (87%) · 2: 109 · 3: 13 · 4–5: 3** → 125 con 2 o más (13%); en 101 de ellas las vecinas abren en años distintos (mediana 2 años de diferencia). Para esas, el efecto en los años siguientes puede incluir la segunda apertura (más jardines cerca); son pocas.

**Cuántas quedan en cada grupo** (`tend_pe_vec_extra`, `tend_lab_vec_extra`; UV = máximo de UV con datos en algún año; niños y madres en 2016):

| Grupo (`g1_vec`) | UV (matrícula) | Niños 0–4 (2016) | UV (laboral) | Madres (2016) |
|---|---|---|---|---|
| **Control** (sin vecina tratada) | **3.136** | **188.860** | **3.204** | **304.898** |
| Vecina tratada 2015 | 183 | 14.102 | 186 | 22.924 |
| 2016 | 152 | 7.703 | 155 | 12.633 |
| 2017 | 203 | 11.930 | 204 | 19.431 |
| 2018 | 149 | 15.539 | 149 | 25.001 |
| 2019 | 123 | 10.438 | 124 | 17.091 |
| 2020 | 25 | 1.353 | 25 | 2.198 |
| 2021 | 36 | 2.691 | 36 | 4.531 |
| 2022 | 19 | 1.306 | 19 | 2.035 |
| 2023 | 17 | 1.839 | 17 | 2.921 |
| 2024 | 13 | 927 | 13 | 1.491 |
| **Total vecinas tratadas** | **920** | **67.828** | **928** | **110.256** |
| **Total** | **4.056** | **256.688** | **4.132** | **415.154** |

- Vecinas tratadas = ~23% de las UV y ~26–27% de los niños y madres (son UV algo más pobladas que el promedio del control).
- En la estimación: matrícula N = 42.426 UV-año, 4.104 UV; laboral N = 43.062 UV-año, 4.130 UV.
- Igual que en todas las bases, el número de UV con datos salta en 2022 (matrícula 3.843 → 4.034; laboral 3.904 → 4.107): el tema del pendiente urgente.
- Comparación con el estudio principal: 319 UV tratadas (directas) → 920 UV vecinas tratadas. Una UV tratada tiene varias vecinas (en promedio, cada tratada "trata" a ~3 UV sin jardín).

Pesos: `tend_pe_vec_extra` y `tend_lab_vec_extra`. Nivel previo (k = −1): matrícula 31,4%; empleo 56,4%; ingreso 314.653. Gráficos: `graficos/vec_matricula.png`, `vec_empleo.png`, `vec_ingreso.png` (vecinas vs efecto directo).

| | Vecinas: efecto k = 0–9 | ee | p | % | Directo (16/11) | Vecinas / directo | Pre p (con / sin k ≤ −5) |
|---|---|---|---|---|---|---|---|
| **Matrícula (pp)** | **+0,86** | 0,31 | **0,005** | +2,7% | +3,01 | ~29% | 0,16 / 0,18 |
| Empleo madres (pp) | +0,34 | 0,22 | 0,12 | +0,6% | +0,97 | ~35% | 0,24 / 0,69 |
| Ingreso madres ($) | +6.776 | 2.470 | 0,006 | +2,2% | +11.315 | ~60% | 0,17 / 0,09 |

Coeficientes por k:
- Matrícula: salta en k = 0 (+0,84) y se mantiene en ~+0,8 a +1,0 hasta k = 4; después +0,5 a +1,2 con IC más anchos. Previos: −0,17 · **+0,80 (k = −4, ee 0,43)** · +0,09 · −0,07.
- Empleo: ~0 en k = 0–1, sube a +0,45 / +0,49 / +0,68 (k = 2–4; k = 4 significativo), después baja. Previos ~0 (k ≤ −5: −1,05).
- Ingreso: **los previos suben de forma continua**: −10,0 (≤ −5) · −6,5 · −4,7 · −2,2 · 0 · +2,9 · +3,8 · +5,2 · +9,2 · +11,2 mil (k = −4 y −3 significativos solos). Es una línea que viene de antes.

**Lectura (solo lo que dicen los coeficientes)**
1. **Matrícula: sí hay efecto en las vecinas.** Cuando abre un jardín al lado, la matrícula de los niños de la UV vecina sube +0,9 pp de inmediato, cerca de 1/3 de lo que sube en la UV que recibe el jardín. Calza con que los niños de la UV vecina también van al jardín nuevo (las UV son chicas). Sin pre-tendencias claras.
2. **Empleo: positivo pero no significativo** en promedio (+0,34); significativo solo en k = 4.
3. **Ingreso: no se puede leer como efecto.** Los coeficientes previos ya venían subiendo de forma continua; lo de después sigue la misma línea. Es parecido a lo que vimos en el placebo de ingreso y en el número de mujeres (UV que venían cambiando desde antes).
4. **Consecuencia para el resultado principal (cuenta aproximada, no estimada):** el control del estudio principal son todas las UV nunca tratadas, y ~27% de sus niños y madres vive en una UV con una vecina tratada. Si esas UV suben +0,86 en matrícula cuando abre el jardín vecino (al mismo tiempo que las tratadas), el control también sube un poco, y el efecto principal queda **subestimado**. Orden de magnitud: 27% × 0,86 ≈ 0,2 pp en matrícula (efecto principal ~3,0 → ~3,2) y 27% × 0,34 ≈ 0,1 pp en empleo (~0,97 → ~1,06). Es una cota gruesa: supone que todas esas vecinas ya están "afectadas".

---

## 7. Bloque 6: robustez (do-file 32) (24/11)

**A. Mudanzas sin las cohortes 2015–2017** (`mueve24` existe desde 2017, así que esas cohortes no tienen k = −1): ya vista en 3b. La apertura no cambia llegadas ni salidas (laboral: −0,31 / +0,81 pp; fertilidad: −0,12 / +0,73; todas: −0,12 / +0,80; nada significativo, sin pre-tendencias).

**B. Callaway y Sant'Anna con control "todavía no tratadas"** (robustez pedida por el profesor)

**Diseño:**
- **Solo las 319 UV que reciben jardín** en algún momento (299 con datos en 2014). No entran las UV que nunca reciben jardín.
- **Control de cada año = las UV que todavía no abren.** Ejemplo: en 2017, la cohorte 2017 se compara con las cohortes 2018–2024. El control se achica con los años; en 2024 ya no queda (la última cohorte abre en 2024).
- Por qué sirve: compara UV que **todas** terminan recibiendo jardín, más parecidas entre sí (por ejemplo, en tamaño) que las nunca tratadas.
- `csdid`, `long2` (los previos se miden contra k = −1, como en Sun y Abraham), peso fijo por UV (promedio de niños o madres), ventana −5 a 6, errores por bootstrap con semilla fija.
- **Etiquetas:** su versión de csdid entrega `Tm6`–`Tm2` y `Tp0`–`Tp6` (+ `Pre_avg` y `Post_avg`). Se lee `Tm#` = k = −# (k = −1 es la referencia, vale 0 y no aparece). No está 100% confirmado.
- **Ojo con los k altos:** se identifican comparando cohortes tempranas con muy pocas UV todavía no tratadas (ej.: k = 6 de la cohorte 2017 es 2023, y el control ese año son solo las 4 UV de la cohorte 2024).

Gráficos (SA principal vs CS): `graficos/cs_matricula.png`, `cs_empleo.png`, `cs_ingreso.png`, `cs_fertilidad.png`.

| | CS: efecto promedio (`estat simple`) | ee | p | CS `Post_avg` | SA principal (k = 0–9 pond.) | SA (k = 0–6, simple) | CS `Pre_avg` (ee) |
|---|---|---|---|---|---|---|---|
| **Matrícula (pp)** | **+3,40** | 0,76 | < 0,001 | +3,45 | +3,01 | +3,06 | +0,08 (0,58) |
| **Empleo (pp)** | **+1,67** | 0,53 | 0,002 | +1,71 | +0,97 | +0,82 | −0,80 (0,51) |
| Ingreso ($) | +10.218 | 6.640 | 0,12 | +12.369 | +11.315 | +10.926 | −4.722 (6.249) |
| Tuvo hijo (pp) | −0,19 | 0,23 | 0,40 | −0,07 | −0,15 | −0,11 | −0,03 (0,16) |

Coeficientes por k (CS):
- Matrícula: previos −0,61 · −0,06 · +0,60 · +0,20 · +0,28 (k = −6 a −2); después +3,0 · +3,3 · +3,3 · +3,4 · +3,9 · +3,9 · +3,4. Igual a SA.
- Empleo: previos **−1,48 · −1,21 · −1,10** · −0,19 · 0,00 (k = −6 a −2; k = −4 significativo solo); después +0,07 · +0,55 · +1,15 · +2,06 · +2,34 · +2,77 · +3,05. Misma rampa que SA, pero más empinada.
- Ingreso: previos −1,7 · −6,5 · −9,5 · −4,0 · −1,9 mil; después −1,3 · +2,8 · +11,2 · +19,3 · +21,2 · +19,9 · +13,4 mil.

**Lectura (solo lo que dicen los coeficientes)**
1. **Matrícula: robusta.** Con otro estimador y otro grupo de control da lo mismo (+3,4 vs +3,0), con el mismo salto inmediato y sin pre-tendencias.
2. **Empleo: también positivo y significativo, y más grande** (+1,7 vs +1,0), con la misma forma de rampa. Pero los previos lejanos (k = −6 a −4) son negativos (−1,1 a −1,5 pp): entre esos años y k = −1, el empleo de las tratadas subía respecto de las que abren más tarde. Parte de la rampa podría ser esa tendencia. Sin contar los lejanos, los previos cercanos (k = −3, −2) están en 0.
   - En SA, el agrupado k ≤ −5 era **positivo** (+0,9); aquí los lejanos son **negativos**. Son comparaciones distintas (SA: cohortes tardías vs nunca tratadas; CS: cohortes tardías vs aún más tardías), así que no tienen por qué coincidir. Los dos los forman las mismas cohortes tardías (2020–2024, donde la 2022 pesa mucho) → conecta con el pendiente urgente.
3. **Ingreso:** positivo, no significativo en promedio (p = 0,12); los previos bajan y suben (k = −4: −9,5 mil), menos limpio que en SA.
4. **Fertilidad:** cero, igual que en SA.

---

## 8. Bloque 7: superficie de la UV (do-file 35) (24/11)

**Pregunta:** en UV muy grandes (más rurales), el jardín queda lejos de muchas familias: ¿el efecto se diluye? Reemplaza la heterogeneidad por **población** del 16/11 (que quedó fuera del informe).

**Diseño:** `grande_sup = 1` si la UV está sobre la **mediana de superficie** de las UV de la muestra (2,58 km²; `uv_superficie.dta`, calculada con `code/build/11_superficie_uv.py`). Clasificación fija. Cada grupo se estima por separado con el modelo de siempre (03 para matrícula, 02 para empleo e ingreso, 01 para fertilidad), con su propio control (nunca tratadas del mismo grupo).

| | UV chicas (≤ 2,58 km²) | UV grandes (> 2,58 km²) |
|---|---|---|
| Superficie: mediana (mín.–máx.) | 0,34 km² (0,009–2,58) | 34,8 km² (2,59–48.466) |
| UV tratadas | 182 | 137 |
| UV control | 2.065 | 2.109 |
| Media control: matrícula / empleo / ingreso | 35,0% / 56,4% / 359.309 | 31,4% / 50,0% / 260.032 |

Las grandes son más pobres y con menos matrícula y empleo de base. Los mismos números que el test local (182/137): la clasificación está bien.

Pesos: los generales (madres o niños tratados por k de todas las UV; aproximación, como en la heterogeneidad del 16/11). Gráficos: `graficos/sup_matricula.png`, `sup_empleo.png`, `sup_ingreso.png`, `sup_fertilidad.png`.

| | Chicas: efecto k = 0–9 | p | Grandes: efecto k = 0–9 | p | Diferencia (p) | Pre p chicas / grandes (con k ≤ −5) |
|---|---|---|---|---|---|---|
| **Matrícula (pp)** | +2,47 (0,40) | < 0,001 | **+4,19** (0,85) | < 0,001 | −1,7 (0,07) | 0,60 / 0,73 |
| **Empleo (pp)** | +0,93 (0,33) | 0,005 | +0,67 (0,46) | 0,15 | +0,26 (0,65) | 0,39 / 0,34 |
| Ingreso ($) | **+14.060** (3.440) | < 0,001 | +4.291 (4.530) | 0,34 | +9.766 (0,09) | 0,24 / 0,80 |
| Tuvo hijo (pp) | −0,07 (0,15) | 0,64 | −0,36 (0,20) | 0,07 | +0,29 (0,24) | **0,06 / 0,05** |

Coeficientes por k:
- Matrícula grandes: +3,7 · +4,7 · +4,8 · +3,4 · +4,1 · +4,3 · +5,5 (k = 0–6); chicas: +2,3 a +2,9.
- Empleo: las dos con la misma rampa (chicas +0,1 → +2,2 en k = 7; grandes +0,1 → +2,0 en k = 7).
- Ingreso grandes: previos −13,1 · −9,9 · −6,0 · −4,9 mil (suben hacia 0), después ~0 hasta k = 2 y +5 a +25 mil desde k = 6.
- Fertilidad: pre-tendencias en el límite en los dos grupos (grandes: k ≤ −5 +1,03; −4 +0,44; −3 −0,43).

**Lectura (solo lo que dicen los coeficientes)**
1. **La primera etapa NO se diluye en las UV grandes; al contrario, es más grande:** +4,2 pp vs +2,5 pp (diferencia significativa al 10%). En las grandes la matrícula de base es menor (31% vs 35%).
2. **Empleo: no se distingue entre grupos.** Misma rampa; en las grandes el promedio no es significativo (más ruido: menos tratadas y ee mayor), pero la diferencia con las chicas es chica y no significativa (p = 0,65).
3. **Ingreso: más en las chicas** (+14 mil vs +4 mil), diferencia significativa solo al 10%. En las grandes, los previos suben hacia 0 antes de abrir.
4. **Fertilidad:** sin efecto en las chicas; en las grandes −0,36 (p = 0,07), pero con pre-tendencias en el límite (p = 0,05). No se puede leer como efecto.
5. **Respuesta a la pregunta:** no hay evidencia de que el efecto se diluya en las UV de mayor superficie: la matrícula sube incluso más y el empleo sube parecido.
6. Comparación con población (16/11, `sa_w_chica` / `sa_w_grande`, otra dimensión): poco pobladas matrícula +7,1 y empleo +3,3 (74 tratadas, ee ~1,2); muy pobladas +2,8 y +0,92. Superficie y población no son lo mismo (una UV rural puede ser grande y poco poblada; una urbana, chica y muy poblada).


---

## Preguntas al preparar la presentación (24/11): ingreso con efecto fijo de mujer

**¿Siempre salió así el k = 9?** No. Efecto fijo de mujer, ingreso con ceros, k = 9:
- 14/10 (muestra antigua; ingreso como % del promedio del año): +4,3% (no significativo).
- 04/11 (madres entran el primer año en que aparecen; misma variable): −6,8% (ee 3,0).
- 16/11 (ingreso en pesos de 2024): −28,7 mil (no balanceada), −22,5 mil (balanceada).
Cambiaron la muestra y la variable entre extracciones; no sabemos cuál de los dos cambios lo produce.

**¿Sale mejor la no balanceada?** No. Promedio +1,1 mil (balanceada +1,9); años 0–4 +2,8 (p = 0,11); k = 9 más negativo (−28,7 mil). Su punto k ≤ −5 es menor (+6,6 mil, no significativo; balanceada +10,4, significativo).

**¿Qué significa "k = 8–9 solo las cohortes 2015–2016"?** Los datos llegan a 2024. Para estar 9 años después de la apertura hay que abrir en 2015, así que k = 9 lo estima **solo la cohorte 2015** (~50 UV): su cambio entre 2014 y 2024 menos el cambio del control. k = 8 lo estiman 2015 y 2016. No dice que tratadas y control fueran distintas esos años; dice que ese punto es una sola cohorte, no el promedio de todas, y por eso es más ruidoso. Sin los k = 8–9 (6,5% del peso del promedio), el efecto fijo de mujer da +2,9 mil (no significativo): la diferencia con el nivel UV (+11,3) no viene solo de esos años.
- Dato crudo (nivel UV, `tend_lab`): la cohorte 2015 está 4–6 mil bajo el control en 2015–2019 y 10–20 mil sobre el control en 2021–2024 (respecto de 2014). Siguiendo a las mismas mujeres, en cambio, k = 9 da −22 a −29 mil. En esa cohorte, quienes vivían ahí al inicio cambian distinto de quienes viven ahí en 2024. Descriptivo; no sabemos por qué.

**Lámina 19 (cómo quedó):** sin la pregunta. Interpretación: empleo con efecto fijo de mujer conserva 2/3 del efecto a nivel UV (0,66 vs 0,97 pp); ingreso, menos de 1/5 (1,9 vs 11,3 mil). Posibles razones (hipótesis, no separadas): madres que ya no viven en su UV de origen, y que a nivel UV influya quiénes viven ahí (placebo de ingreso también sube).


## Preguntas al preparar la presentación (24/11): orden de nacimiento (lámina 23)

**¿Son tres submuestras (mujeres con 1, 2 o 3 hijos)?** No. Es la **misma muestra** de fertilidad (18–35 en 2014) y el mismo modelo que `tuvo_hijo`, corrido tres veces con distinta Y (`30`, líneas 55–57). Cada año se cuentan los hijos que la mujer tenía antes (`hijos_antes`, de la base de hijos). Si ese año tiene un hijo y antes tenía 0 → `tuvo_1ro`; 1 → `tuvo_2do`; 2 o más → `tuvo_3mas`. Una misma mujer puede aportar a distintas variables en distintos años (1° en 2016, 2° en 2019). El denominador es **todas** las mujeres: `tuvo_2do` = % de todas las mujeres que tuvo su 2° hijo ese año, no % entre las que tenían 1.

**¿Por qué suman `tuvo_hijo`?** Cada nacimiento recibe exactamente una etiqueta (1°, 2° o 3°+). Si `tuvo_hijo` = 1, exactamente una de las tres vale 1; si es 0, las tres valen 0. Como el modelo es lineal, los coeficientes también suman (−0,07 − 0,03 − 0,06 ≈ −0,15). Revisado en el log (`tab suma tuvo_hijo`).

**La versión por submuestras existe (16/11, `sa_w_h0/h1/h2`):** grupos fijos por hijos **antes de 2014**, Y = `tuvo_hijo`. Sin hijos −0,14 (p = 0,42); 1 hijo −0,09 (p = 0,68); 2+ −0,20 (p = 0,30; pre p = 0,02). Nada en ningún grupo. El 16/11 se decidió no mostrar ese gráfico.

**Decisión (24/11, lámina 23):** se muestra solo la versión por grupos de hijos antes de 2014 (16/11, `sa_w_h0/h1/h2`), porque es la comparación más limpia: el grupo se fija antes de toda apertura (misma lógica que "trabajaban en 2014", no condicionar en algo que el jardín puede cambiar). El orden de nacimiento (30) define "2° hijo" con los hijos tenidos después de 2014, que el jardín podría cambiar. Ojo al leer la B: el grupo no cambia aunque la mujer tenga más hijos después (en k altos un nacimiento del grupo "1 hijo" puede ser el 3°).
