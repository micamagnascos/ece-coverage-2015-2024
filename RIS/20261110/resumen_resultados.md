# Resumen de resultados: extracción 10/11/2026

Carpeta `RIS/20261110/`. Son robusteces de lo que se dejó corriendo el 04/11. Se comparan con la principal de la extracción 04/11 (`RIS/20261104/`).

## Qué queríamos saber

| # | Do-file | Pregunta | Archivo |
|---|---|---|---|
| 1 | 23 A | ¿El resultado depende del estimador? Callaway-Sant'Anna en vez de Sun-Abraham, con el mismo control (nunca tratadas) | `log_robustez_cs_20261103.txt`, `cs_empleo_formal.png` |
| 2 | 23 B | ¿Depende de qué UV uso como control? Se suman como control las ~2.400 UV que ya tenían jardín en 2014 (excluidas en la principal) | `coefs_ctrl_stock.csv` |
| 3 | 21 | ¿El efecto laboral aparece en todas las mujeres v60 de hasta 49 años, no solo en las madres de la muestra? (pedido de profesores 22/10) | `coefs_lab_todas.csv` |
| 4 | 14 | ¿La primera etapa depende de la edad del niño cuando abrió el jardín? (pedido 15/10) | `log_expo_pe_20261019.txt` |

No se extrajeron: el 24 (UV fija desde 2022; corrió con `uv_fija` en float, EE no válidos) y el 20 (vecinas; no se corrió).

Promedio post = promedio simple de k = 0 a 9. En SA no tiene EE porque no se extrajeron las V; en CS lo da `Post_avg`.

## 1. Callaway-Sant'Anna (23 A)

| Outcome | SA principal, prom. post | CS `Post_avg` (EE) | CS `Pre_avg` (EE) |
|---|---|---|---|
| Tasa de matrícula | ≈ 0,030 (k 0–7) | 0,029 (0,004) | 0,003 (0,005) |
| Empleo formal | 0,0112 | 0,0121 (0,0032) | −0,0006 (0,0037) |
| Ingreso con ceros (`ingreso_rel`) | 3,64 | 3,74 (1,04) | 1,22 (1,22) |
| Tuvo hijo (18–35 en 2014) | — | −0,0024 (0,0013), p = 0,07 | 0,0006 (0,0014) |

- Los coeficientes por k son casi los mismos que en SA. Empleo k = 5: CS 0,0142, SA 0,0124. Fertilidad k = 8: CS −0,0072, SA −0,0069.
- Era lo esperable: con el mismo control (nunca tratadas), CS y SA son casi el mismo estimador. Las diferencias son que CS no controla por `per_edad` y usa un peso fijo por UV.
- CS no agrupa los pre: aparece `Tm6`, que en SA queda dentro de k = −5. Con `long2` no hay `Tm1`, porque es la referencia.
- Ingreso: el salto lejano antes de la apertura (`Tm6` = 4,8, p = 0,06) es el mismo que el k = −5 de SA (4,5). No es del estimador.

## 2. UV con jardín en 2014 como control (23 B)

- Controles: 6.545 UV (en la principal, ~4.130). Tratadas: las mismas 319. Regresión: N = 72.085, n_uv = 6.833.

| | Principal | Con UV de stock | Diferencia |
|---|---|---|---|
| Empleo, prom. k 0–9 | 0,0112 | 0,0094 | −16% |
| Empleo, k = 5 (EE) | 0,0124 (0,0038) | 0,0108 (0,0038) | |
| Empleo, k = −5 (EE) | 0,0090 (0,0055) | 0,0097 (0,0054) | |
| Ingreso con ceros, prom. k 0–9 | 3,64 | 2,98 | −18% |
| Ingreso con ceros, k = −5 (EE) | 4,51 (2,40) | 5,67 (2,55) | |

- La forma es la misma y la significancia también; el tamaño baja un poco más de 15%.
- Hay dos lecturas posibles, y con lo extraído no se distinguen:
  - Las UV de stock tienen una tendencia de empleo algo más alta, que sube el contrafactual.
  - Las UV de stock que abrieron otro jardín después de 2014 quedan como control (`replace g1 = 0`). Ese control está parcialmente tratado y empuja el efecto hacia 0.
- El salto lejano del ingreso antes de la apertura (k = −5) sigue apareciendo y es algo mayor.

## 3. Todas las mujeres v60 (21)

- N = 46.754 UV-año, n_uv = 4.468 (casi las mismas UV que la principal; cambian las mujeres dentro de cada UV). Tasa de empleo de control: 54,5% (principal: 54,6%).

| | Principal (madres) | Todas las mujeres |
|---|---|---|
| Empleo, prom. k 0–9 | 0,0112 | 0,0057 |
| Empleo, k = 5 (EE) | 0,0124 (0,0038) | 0,0074 (0,0037) |
| Empleo, k = 7 (EE) | 0,0220 (0,0056) | 0,0129 (0,0051) |
| Empleo, k = −5 (EE) | 0,0090 (0,0055) | **0,0130 (0,0047)** |
| Ingreso con ceros, prom. k 0–9 | 3,64 | 3,01 |
| Ingreso con ceros, k = −5 (EE) | 4,51 (2,40) | 4,81 (1,96) |

- El efecto en empleo es cerca de la mitad del de las madres. Es lo esperable si el jardín mueve sobre todo a las mujeres con hijos pequeños.
- El ingreso con ceros baja menos (−17%).
- Ojo: el k = −5 de empleo es significativo aquí (en la principal no). Es el grupo de 5 o más años antes, que mezcla pocas cohortes.
- Edad 18–49 bien aplicada: el 21 solo exige `per_edad <= 49`, pero el piso de 18 ya viene de la base (`rsh_uv_panel_2014_2024.do`, `keep if per_edad >= 18 & per_edad <= 70` en cada año).
- No se extrajo el número de mujeres. Si se quiere describir la muestra, hay que anotarlo del log del 21.

## 4. Exposición por edad del niño (14)

Un niño por fila, nacidos 2010–2020, observados todos los años esperados entre los 0 y 4 años. Y = años matriculado entre los 0 y 4 años. EF de UV y de año de nacimiento, cluster por UV.

| Grupo (edad cuando abrió) | Niños | Coef. (EE) |
|---|---|---|
| 1: nació el año de la apertura o después (≤ 0) | 15.639 | 0,127 (0,024) |
| 2: tenía 1–2 años | 10.539 | 0,121 (0,021) |
| 3: tenía 3–4 años | 12.950 | 0,040 (0,017) |
| Referencia: nunca tratadas + niños de UV tratadas con 5 años o más | 427.125 + 30.460 | Media de control: 1,39 años |

N = 496.656 niños, 4.079 UV.

- Exposición desde que nace: +0,13 años de matrícula (≈ 1,5 meses), sobre 1,39 años de base (+9%).
- Exposición desde 1–2 años: casi lo mismo (+0,12). Exposición desde 3–4 años: un tercio (+0,04).
- La magnitud cuadra con la primera etapa de la UV. +3 pp de matrícula por año, durante los años en que el niño está expuesto entre 0 y 4, da ≈ 0,15 (grupo 1), ≈ 0,10 (grupo 2) y ≈ 0,045 (grupo 3).
- Que el grupo 1 y el 2 sean casi iguales sugiere que el año extra de exposición del grupo 1 (la edad 0, sala cuna) agrega poca matrícula.
- Ojo: se pierde el 34% de los niños por no tener todos los años esperados (256.765 de 753.478). La tabla `tab n_anios esperado` salió cortada en la extracción.
