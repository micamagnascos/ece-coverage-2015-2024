# Resumen de resultados, extracción extraordinaria 01/12/2026

Extracción pedida el 01/12 y recibida el mismo día. Revisión en conjunto, un bloque a la vez.

## Qué se corrió y para qué

- **`29_trabajaban2014_meses.do`**. Madres separadas según si trabajaban en 2014 (`tr14`) o no (`notr14`). Agrega el ingreso con ceros de las que no trabajaban (pendiente #2) y los meses trabajados con ceros de los dos grupos (#2b). En la tesis el ingreso de las que trabajaban sube +7,3 mil. Se quería ver qué pasa con el ingreso de las que no trabajaban y si las que trabajaban suben sus meses. Va en resultados §5.
- **`28_todas_1835.do`**. Rehace el 28 del 23/11 (todas las mujeres y placebo) con la misma muestra del 01 de fertilidad, mujeres v60 de 18 a 35 años en 2014. El 28 viejo no tenía ese corte (mujeres de 18 a 49 cada año, entraban y salían por edad). Agrega el placebo balanceado (`sa_w_bal_sinh5`). Va en robustez §3 (placebo) y §5 (todas balanceada).

## Revisión técnica

- `revisar_extraccion.py`: 2 coefs (234x8 y 105x8) y 22 V, todos cuadran con su modelo.
- **Falta `v_tr14_meses_todas.csv`** (estaba en el correo, no vino). Sin él no hay efecto promedio de meses de las que trabajaban; los coeficientes por k sí están.
- Los números anotados a mano en el RIS como "todas balanceada, empleo" eran del placebo balanceado, empleo. Los correctos están en los coefs.

## Bloque 1. Muestra del 28 nuevo

| | 28 nuevo | 01 fertilidad (16/11) |
|---|---|---|
| Todas, `sa_w` | N = 46.590, 4.460 UV | N = 46.590, 4.460 UV |
| Todas, balanceada | N = 45.702, 4.341 UV | N = 45.702, 4.341 UV |

- Mujeres 1.022.069 (igual al 01). Balanceada, 301.834 (29,5%). Placebo, 479.104 (46,9%).
- Placebo, 46.014 UV-año y 4.431 UV. Placebo balanceado, 43.851 y 4.153.
- Medias del control. Todas, empleo 59,1%, ingreso 371 mil, meses 5,5. Todas balanceada, 56,3%, 349 mil, 5,2. Placebo, 62,6%, 396 mil. Placebo balanceado, 58,5%, 366 mil.

**Conclusión.** El 28 usa exactamente las mismas mujeres que el 01. El placebo tiene algo menos de UV (UV chicas sin mujeres sin hijos pequeños) y medias más altas (las mujeres sin hijos pequeños trabajan más).

## Bloque 4. Madres según si trabajaban en 2014 (29)

### Ingreso con ceros

Gráfico, `graficos/trab14_ingreso.png` (Ingreso con ceros, madres según si trabajaban en 2014, do-file 29).

| k | −3 | −2 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|---|---|
| Trabajaban (media 524 mil) | 0,0 | −0,4 | +1,5 | +2,7 | +6,4 | +10,0 | +10,7 | +12,9 | **+15,7*** | +14,4 |
| se | 4,4 | 2,8 | 2,2 | 3,3 | 4,4 | 5,1 | 6,2 | 7,1 | 7,3 | 8,8 |
| No trabajaban (media 131 mil) | −1,2 | +1,0 | −1,0 | −2,8 | −1,8 | +3,5 | +10,0 | **+13,6*** | +12,4 | +13,7 |
| se | 2,6 | 1,4 | 1,7 | 2,4 | 3,7 | 4,7 | 5,7 | 6,5 | 7,5 | 9,5 |

Miles de pesos al mes. * = significativo al 5%.

- **Trabajaban.** Sube de forma pareja desde k = 2, sin pre-tendencias. Por año solo k = 6 es significativo (≈ +3% de la media). El promedio de la tesis (+7,3 mil, p = 0,046) es el que permite decir que aumenta.
- **No trabajaban.** Plano hasta k = 3, después sube. Solo k = 5 es significativo. Menos preciso.
- Desde k = 4 los dos grupos suben parecido en pesos (10–14 mil), pero sobre bases muy distintas (≈ +10% contra ≈ +3%).

**Lectura de Mica.** Aumenta en las que trabajaban (al borde de la significancia por año). En las que no trabajaban hay tendencia al alza menos significativa, que podría venir de las pocas madres que entran a trabajar en cada UV (dilución).

**Cuenta de la dilución.** El empleo de las que no trabajaban sube +1,2 a 1,3 pp en k = 4–5. Con un sueldo cercano al mínimo (≈ 500 mil), el ingreso promedio subiría ≈ +6,5 mil. Se observa +13,6 mil en k = 5, pero con IC de +0,9 a +26 mil, que incluye los +6,5 mil. Es compatible con la explicación de pocas madres que entran a trabajar. El ingreso no es "demasiado grande", es impreciso.
- La dilución viene de promediar sobre todas las madres del grupo (la mayoría con ingreso cero), no del tamaño de la UV. El tamaño de la UV afecta la precisión.

### Meses trabajados en el año (con ceros)

Gráfico, `graficos/trab14_meses.png` (Meses trabajados, madres según si trabajaban en 2014, do-file 29).

| k | −3 | −2 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|---|---|
| Trabajaban (media 7,4) | −0,02 | −0,01 | +0,02 | +0,03 | +0,04 | +0,08 | +0,09 | +0,10 | **+0,12*** | **+0,15*** |
| se | 0,04 | 0,03 | 0,02 | 0,03 | 0,04 | 0,05 | 0,05 | 0,05 | 0,06 | 0,07 |
| No trabajaban (media 2,4) | 0,00 | +0,02 | −0,01 | −0,01 | −0,01 | +0,01 | +0,08 | **+0,14*** | +0,08 | +0,11 |
| se | 0,04 | 0,02 | 0,02 | 0,04 | 0,05 | 0,05 | 0,06 | 0,07 | 0,07 | 0,09 |

**Lectura de Mica.** Parecido al de empleo.

- **No trabajaban.** Calza con su empleo (sube desde k = 4, máximo en k = 5). Si 1,3 de cada 100 madres empiezan a trabajar todo el año, los meses promedio suben ≈ 0,013 × 12 ≈ +0,16; se observa +0,14.
- **Trabajaban.** Los meses salen más claros que el empleo. Su empleo no es significativo en ningún k (máx. +0,8 pp en k = 6); los meses sí lo son en k = 6 y 7 (+0,12 y +0,15, ≈ 4 días más al año, ≈ +2% de la media).

**Pregunta de Mica. ¿Las que ya trabajaban podrían estar trabajando más meses?** Sí. Frase segura, "las madres que ya trabajaban en 2014 registran más meses trabajados al año después de la apertura, cerca de 4 días más hacia k = 6–7". Meses con ceros no condiciona en trabajar. No se sabe si es que trabajan meses que antes no trabajaban o que dejan menos el trabajo durante el año.

**Pregunta de Mica. ¿Puede ser una razón de que ganen más?** Puede ser, como hipótesis. Ingreso y meses de las que trabajaban tienen la misma forma (suben de a poco desde k = 2–3, significativos en k = 6–7). Cuenta gruesa, sin descomposición: 524 mil al mes con 7,4 meses trabajados ≈ 850 mil por mes trabajado; 0,12 meses × 850 mil ÷ 12 ≈ +8,5 mil al mes, contra +15,7 mil observados en k = 6. Los meses podrían explicar cerca de la mitad; el resto podría ser sueldo, horas o algo del barrio. No se puede separar.

**Para la tesis (resultados §5).** Resultado complementario, no central. "El aumento del ingreso de las madres que ya trabajaban en 2014 coincide con un aumento en los meses trabajados en el año." Sin descomposición (regla de los profes); la cuenta de "la mitad" queda para notas o la reunión.

## Bloque 2. Todas las mujeres de 18 a 35 en 2014 (28)

### Empleo

Gráfico, `graficos/todas_empleo.png` (Empleo, todas las mujeres de 18 a 35 en 2014, do-file 28). Azul muestra completa (media 59,1%), naranjo balanceada (media 56,3%).

**Lectura de Mica.** Aumenta. **Pregunta. ¿Es lo mismo que habíamos hecho?** Sí, mismo modelo que la balanceada del 23/11, solo cambia la muestra (18–35 en 2014 en vez de 18–49 cada año). Mismo patrón (plano antes, sube parejo después), cada k ≈ 0,1 pp más alto.

| k | −3 | −2 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|---|---|
| Balanceada 23/11 (pp) | 0,00 | +0,06 | +0,22 | +0,46 | +0,86 | +1,03 | +1,21 | +1,25 | +1,38 | +1,81 |
| Balanceada nueva (pp) | +0,10 | +0,09 | +0,27 | +0,65 | +0,95 | +1,13 | +1,33 | +1,37 | +1,43 | +1,98 |

**Promedio k = 0 a 9** (`analisis/promedio_bal_todas.py`). No se extrajo `tend_todas_1835` (lo dejé fuera del correo por los conteos <10; error mío, se necesitan como pesos). Se usan los pesos del 23/11 (obs tratadas por k, `tend_todas_extra`, grupo todas); dependen sobre todo del año de apertura de cada UV, que no cambia.
- Con esos pesos, el viejo da +1,02 (0,30), no +0,92 → el +0,92 de la tesis usó otros pesos.
- Nuevo, pesos 23/11, **+1,14 pp (0,33)**, ≈ +2% de la media. Promedio simple +1,35 (0,35).
- Para la tesis, +1,1 pp (0,33), con nota sobre los pesos.

### Ingreso

Gráfico, `graficos/todas_ingreso.png` (Ingreso con ceros, todas las mujeres de 18 a 35 en 2014, do-file 28). Azul completa (media 371 mil), naranjo balanceada (media 349 mil).

- Balanceada, promedio k = 0 a 9 (pesos 23/11), **+7,5 mil (4,3)**, p ≈ 0,08 (23/11 era +8,8 mil (3,4)). Simple +6,5 mil (6,5).
- Después de k = 3 la completa sube más (k = 6, +27,6 contra +16,0 mil).
- Pre de la balanceada, −12,3 / −6,6 / −3,4 / −0,9 mil (k ≤ −5 a −2), ninguno significativo solo.

**Lectura de Mica.** Aumenta, pero menos en la balanceada. Se ve pre-tendencia.

**Pre-tests conjuntos (V completa)**

| p | k ≤ −5 a −2 | k = −4 a −2 |
|---|---|---|
| Ingreso, balanceada | 0,31 | 0,36 |
| Ingreso, completa | 0,46 | 0,33 |
| Empleo, balanceada | 0,79 | 0,92 |
| Empleo, completa | 0,62 | 0,67 |

Ninguno rechaza. Empleo claramente plano. Ingreso, la forma (subida pareja) es la que estas pruebas detectan mal (Roth 2022; Baker et al.).

## Bloque 3. Placebo

Pendiente.

## Bloque 3. Placebo, mujeres que nunca tienen hijo menor de 5 (28)

### Empleo

Gráfico, `graficos/placebo_empleo.png` (Empleo, placebo, do-file 28). Azul completa (media 62,6%), naranjo balanceado (media 58,5%).

| k | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| Placebo 23/11 (18–49 cada año) | −0,02 | +0,02 | +0,27 | +0,06 | +0,11 | +0,38 | +0,19 | +0,78 |
| Placebo nuevo | +0,16 | +0,48 | +0,87 | +0,69 | +0,46 | +1,24 | +1,42 | **+2,14*** |
| Madres (02, 16/11) | +0,09 | +0,52 | +0,61 | +0,83 | +1,04 | +1,24 | +1,44 | +2,20 |

Promedio k = 0 a 9 (pesos 23/11, grupo sinh5). Placebo 23/11 +0,19 (0,29); nuevo +0,85 (0,49), p ≈ 0,08; nuevo balanceado +0,88 (0,54), p ≈ 0,10.

**Lectura de Mica.** No es significativo, pero el de la muestra anterior era mucho menos. Hay un mini efecto y debería ser cero.

- Con la muestra corregida, el placebo sube casi lo mismo que las madres k por k; solo es menos preciso. Ya no muestra que el efecto en empleo sea solo de las madres (deja de ser evidencia a favor del canal del cuidado). No dice que el efecto en madres sea falso.
- Hipótesis (no medidas). (a) El jardín contrata mujeres (educadoras, técnicas, auxiliares, formales). Cuenta gruesa, ≈ 67 mujeres de la muestra por UV (exp 4,21), ≈ 33 placebo; +1,4 pp ≈ media mujer por UV, compatible con un jardín de 10–20 trabajadoras. (b) Mujeres sin hijos que cuidan niños del hogar. (c) Algo del barrio.

### Ingreso

Gráfico, `graficos/placebo_ingreso.png` (Ingreso con ceros, placebo, do-file 28). Azul completa (media 396 mil), naranjo balanceado (media 366 mil).

- Completa, sube parejo desde antes (−15,4 / −9,5 / −5,3 / −3,9 mil en k ≤ −5 a −2) y sigue después (+8,2 mil en k = 3, +32,9 mil en k = 6).
- Balanceado, pre −20,3 / −6,0 / −2,2 / −3,6 mil; después +9,3 mil (k = 3), +16,5 mil (k = 6), no significativos.

Revisión pausada aquí (01/12). Pendiente, lectura de Mica del ingreso del placebo y qué hacer con el placebo en la tesis.

## Decisión para la tesis (01/12, al cierre)

- Mica quería poner solo el placebo viejo (23/11). Recomendación, poner **los dos placebos**, porque la muestra correcta es 18–35 en 2014 (la de fertilidad) y elegir solo el viejo sería elegir por resultado. El viejo no está mal hecho, responde otra pregunta (todas las mujeres en edad fértil de la UV cada año).
- Acordado, robustez §3 con las dos versiones. Texto base para trabajar mañana:
  > "En el placebo amplio (todas las mujeres de 18 a 49 sin hijos pequeños) el empleo no cambia. En las mujeres jóvenes sin hijos pequeños sube algo, aunque no de forma significativa. Una explicación posible es que el jardín contrata trabajadoras, en su mayoría mujeres jóvenes del barrio. Por eso no se puede descartar que parte del efecto sobre el empleo opere por canales además del cuidado."
- Mensaje que se mantiene, el jardín se asocia a más empleo formal en las madres, sin pre-tendencias y significativo. El ingreso sigue con cautela.

## Próximos pasos (02/12)

1. Terminar la lectura del ingreso del placebo (Mica).
2. Escribir robustez §3 con los dos placebos.
3. Actualizar robustez §5 (todas balanceada +1,1 pp (0,33), nota sobre pesos) y resultados §5 (29, ingreso de las que no trabajaban y meses).
4. Decidir si comentarle a Andrés el placebo antes del viernes 04/12.
5. Si hay otra extracción, pedir `tend_todas_1835` (pesos) y `v_tr14_meses_todas.csv` (no vino).

## Número de mujeres, mudanzas y composición (conversación 02/12)

Gráfico `graficos/todas_mov_panel.png` (llegadas, salidas y log n° de mujeres, 28, muestra 18–35 en 2014). Llegadas/salidas idénticas a la versión `_fert` del 23/11 (sin cohortes 2015–17). `ln_n_mujeres` no tiene el problema de normalización.

- Las UV tratadas ya venían creciendo antes de la apertura (~2% por año) y siguen igual después. No hay quiebre en k = 0. El jardín no causa el crecimiento.
- Que la UV crezca no es un problema en sí. El problema sería que **el jardín cambie quiénes están en la UV**. Dos vías:
  1. **Mudanzas** (atraer madres de otras UV, p. ej. con más ingresos). Llegadas y salidas no cambian con la apertura.
  2. **Inscripción en el RSH** (pregunta de Mica). JUNJI usa el RSH para postular, así que el jardín podría hacer que madres que ya vivían en la UV se inscriban y aparezcan en los datos sin mudarse. No se mide directo. Ayuda que `ln_n_mujeres` incluye a las que aparecen y no se acelera en k = 0, pero un efecto chico podría no verse.
- Empleo protegido. Balanceada y EF de mujer siguen solo a mujeres de antes de la apertura y el efecto se mantiene. Ingreso no, el EF de mujer no lo confirma.
- **Otra posibilidad (Mica).** Las UV tratadas crecen más por algo propio del barrio, paralelo al jardín, que atrae mujeres con más ingresos. Eso no es composición causada por el jardín, es una **violación de tendencias paralelas**. Se vería como pre-tendencia. En la estimación principal de madres NO hay pre-tendencia en ingreso (p = 0,99; bal 0,80; coefs −3,8 / −1,9 / −1,6 mil en k = −4 a −2, n.s.). Sí la hay en otras muestras (todas, placebo, vecinas), que sirve como alerta pero no invalida el resultado principal.
- **Para el paper.** Contar en el RIS las mujeres que aparecen por primera vez en el RSH cada año por UV y estimar con el mismo modelo.
