# Traspaso, madres según si trabajaban en 2014 (resultados §5), extracción 01/12/2026

Para escribir la sección de resultados §5 de la tesis. Todo viene del do-file 29 (`29_trabajaban2014_meses.do`), extracción del 01/12/2026, revisado en conjunto con Mica el mismo día.

## Qué se estima

- Madres de la muestra laboral (v60, con algún hijo menor de 5 entre 2014 y 2024), en UV sin jardín en 2014. Se separan según si **trabajaban en 2014** (empleo formal en 2014, "trabajaban") o **no trabajaban en 2014** ("no trabajaban"). Solo madres presentes en 2014.
- Mismo modelo que la muestra principal. Sun y Abraham a nivel UV-año, ponderado por número de madres, controla edad promedio, EF de UV y año, errores agrupados por UV. Control, UV nunca tratadas.
- Resultados, empleo formal, ingreso con ceros (pesos de 2024 al mes) y **meses trabajados en el año con ceros** (nuevo).
- Promedios post, k = 0 a 9 ponderados por observaciones tratadas en cada k (mismo criterio que la tabla principal). El ingreso de las que trabajaban reproduce exactamente el número ya usado en la tesis (+7,3 mil, p = 0,046).

## Promedios k = 0 a 9

| Grupo | Resultado | Media control | Efecto | se | p |
|---|---|---|---|---|---|
| Trabajaban | Empleo formal | 76,5% | +0,30 pp | 0,32 | 0,34 |
| Trabajaban | Ingreso con ceros | 524 mil | **+7,3 mil** | 3,6 | **0,046** |
| Trabajaban | Meses trabajados | 7,4 | +0,06 | (sin V) | — |
| No trabajaban | Empleo formal | 29,5% | +0,35 pp | 0,39 | 0,37 |
| No trabajaban | Ingreso con ceros | 131 mil | +4,0 mil | 4,4 | 0,36 |
| No trabajaban | Meses trabajados | 2,4 | +0,03 | 0,05 | 0,54 |

La matriz V de meses de las que trabajaban no vino en la extracción, por eso no tiene se el promedio. Para ese resultado se usan los coeficientes por año.

## Coeficientes por año (k)

Ingreso con ceros (miles de pesos al mes). * = significativo al 5%.

| k | −3 | −2 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|---|---|
| Trabajaban | 0,0 | −0,4 | +1,5 | +2,7 | +6,4 | +10,0 | +10,7 | +12,9 | +15,7* | +14,4 |
| se | 4,4 | 2,8 | 2,2 | 3,3 | 4,4 | 5,1 | 6,2 | 7,1 | 7,3 | 8,8 |
| No trabajaban | −1,2 | +1,0 | −1,0 | −2,8 | −1,8 | +3,5 | +10,0 | +13,6* | +12,4 | +13,7 |
| se | 2,6 | 1,4 | 1,7 | 2,4 | 3,7 | 4,7 | 5,7 | 6,5 | 7,5 | 9,5 |

Meses trabajados en el año (con ceros).

| k | −3 | −2 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|---|---|
| Trabajaban | −0,02 | −0,01 | +0,02 | +0,03 | +0,04 | +0,08 | +0,09 | +0,10 | +0,12* | +0,15* |
| se | 0,04 | 0,03 | 0,02 | 0,03 | 0,04 | 0,05 | 0,05 | 0,05 | 0,06 | 0,07 |
| No trabajaban | 0,00 | +0,02 | −0,01 | −0,01 | −0,01 | +0,01 | +0,08 | +0,14* | +0,08 | +0,11 |
| se | 0,04 | 0,02 | 0,02 | 0,04 | 0,05 | 0,05 | 0,06 | 0,07 | 0,07 | 0,09 |

Empleo de las que no trabajaban, +1,2 y +1,3 pp en k = 4 y 5 (significativos). Empleo de las que trabajaban, ningún k significativo (máx. +0,8 pp en k = 6).

## Figuras

- `RIS/20261201/graficos/trab14_ingreso.png` (y .pdf). "Ingreso con ceros, madres según si trabajaban en 2014". Azul trabajaban, naranjo no trabajaban.
- `RIS/20261201/graficos/trab14_meses.png` (y .pdf). "Meses trabajados, madres según si trabajaban en 2014".
- Ya existentes del 23/11, `RIS/20261123/graficos/trab14_empleo.png` (empleo de los dos grupos + todas las madres; versiones con n en `n_por_k/`).

## Lectura acordada con Mica

1. **Trabajaban.** El ingreso sube de forma pareja desde k = 2, sin pre-tendencias; el promedio es +7,3 mil (p = 0,046), cerca de +1,4% de la media. Sus meses trabajados suben en la misma forma, significativos en k = 6 y 7 (+0,12 y +0,15, unos 4 días más al año, ≈ +2%). Su empleo no cambia de forma significativa.
2. **No trabajaban.** Ingreso y meses en cero hasta k = 3, después suben, con solo k = 5 significativo; los promedios no son significativos. Su empleo sube +1,2 a 1,3 pp en k = 4–5.
3. **Dilución (por qué el ingreso de las que no trabajaban es chico e impreciso).** El promedio incluye a todas las madres del grupo, la mayoría con ingreso cero. Si 1,3 de cada 100 empiezan a trabajar con un sueldo cercano al mínimo (≈ 500 mil), el ingreso promedio sube ≈ +6,5 mil; en k = 5 se observa +13,6 mil con IC de +0,9 a +26 mil, que incluye ese valor. En meses, 0,013 × 12 ≈ +0,16, y se observa +0,14. Es compatible con pocas madres que entran a trabajar.

## Reglas para el texto

- **Sin descomposición** del ingreso en meses y sueldo (regla de los profesores). Frase permitida, "el aumento del ingreso de las madres que ya trabajaban en 2014 coincide con un aumento en los meses trabajados en el año".
- Meses e ingreso son **con ceros**, no condicionan en trabajar. No hacer afirmaciones condicionales a trabajar (márgenes intensivos).
- No se sabe si "más meses" es trabajar meses que antes no trabajaban o dejar menos el trabajo durante el año. Si se menciona, como posibilidades.
- Resultado complementario, no central.
- La cuenta "los meses explicarían cerca de la mitad del ingreso" (0,12 meses × ≈ 850 mil por mes trabajado ÷ 12 ≈ +8,5 mil contra +15,7 mil) es solo para notas o la reunión, **no va en el texto**.
- Escribir "hijo menor de 5", nunca "0 a 4". No usar dos puntos en el texto de la tesis.

## Contexto que ya está en la tesis

- §5 decía "Ingreso de las que no trabajaban, pendiente RIS (#2)". Este traspaso lo resuelve.
- Del 23/11 (no cambia), ingreso de las que trabajaban con EF de mujer +4,4 mil (3,2), p = 0,17; trabajaban 12 meses en 2014, ingreso +7,3 mil (6,4), no significativo.
