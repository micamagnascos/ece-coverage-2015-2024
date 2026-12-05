# El problema del ingreso (conversación 28/11/2026)

Resumen de lo que pasa con el ingreso con ceros, dónde se ve, qué hipótesis se pueden descartar y qué faltaría estimar.

## 1. Los hechos

| Estimación | Ingreso con ceros | Dónde |
|---|---|---|
| Madres, nivel UV (principal) | **+11,3 mil*** | 16/11, tabla principal |
| Madres, balanceada (sin entradas) | **+8,7 mil*** | 16/11, §2.3 / §4.5 |
| Madres, EF de mujer | **+1,3 mil** (ee 2,2; IC −3 a +6) | 16/11, §4.5 / 4.5b |
| Ídem, sin k = 8–9 (solo cohorte 2015) | +2,9 mil, no signif. | 23/11, final |
| Madres que trabajaban en 2014, nivel UV | +7,3 mil** | 23/11, bloque 3 |
| Ídem, EF de mujer | +3,1 mil (años 0–4: +4,4, p ≈ 0,09) | 23/11, bloque 3 |
| **Placebo** (mujeres sin hijo menor de 5) | **+6,9 a 7,4 mil***; empleo no se mueve | 23/11, bloque 2 |
| UV vecinas | +6,8 mil (p = 0,006), pero **pre-tendencias suben de forma continua desde antes** → no se lee como efecto; empleo +0,34 (p = 0,12) | 23/11, bloque 5 |
| CS todavía no tratadas | +10,2 mil (p = 0,12) | 23/11, bloque 6 |

**El problema en una frase.** A nivel UV el ingreso sube más de lo que el empleo puede explicar (sueldo implícito ~1,17 millones por madre nueva, el doble del sueldo promedio), sube también donde no debería (placebo) y casi desaparece al seguir a la misma madre.

## 2. La idea de la dilución (Micaella)

- El resultado es el promedio de **todas** las madres, con ceros. Si 1 de cada 100 empieza a trabajar con sueldo de entrada (~450 mil), el promedio sube ~4,5 mil.
- **Meses calza perfecto:** 0,11 / 0,0097 ≈ 11 meses por madre nueva. Empleo y meses cuentan la misma historia.
- **EF de mujer divide igual** (cada mujer-año es una observación, con ceros). Su IC (−3 a +6 mil) incluye los ~4–5 mil esperados: no dice "no hay efecto", dice "no se distingue de cero".
- **Por qué el empleo se detecta y el ingreso no:** el empleo es 0/1 (ruido acotado); el ingreso es muy disperso. Un efecto igual de diluido se pierde en el ruido del ingreso.
- Ojo: la cuenta del sueldo implícito y cualquier resta (11,3 − 7) son para entender y defender, **no** para el texto (cocientes de estimaciones con error; profes pidieron no descomponer).

## 3. Hipótesis

| Hipótesis | Evidencia | Veredicto |
|---|---|---|
| **A. Efecto real del jardín, diluido** | Esperado (~4–5 mil) cabe en el IC del EF de mujer; meses calza. No alcanza para los 11,3 mil | **Se mantiene** (explica una parte) |
| **B. Mudanzas** (llegan mujeres que ganan más) | Llegadas y salidas sin cambio (madres y todas, cohortes 2018–2024) | **Se descarta** |
| **C. Entradas al RSH** | Crudo: entran algo más después de abrir (`graficos/entradas_por_k.png`). Pero la balanceada (sin entradas) da +8,7 mil | **Debilitada** |
| **D. Atenuación del EF de mujer** (>40% fuera de UV fija; k = 8–9 cohorte 2015) | Sin k = 8–9 sube a +2,9; trabajaban 2014, años 0–4: UV y EF de mujer casi iguales | **Se mantiene** (parte de la brecha) |
| **E. Algo del barrio que sube ingresos** (no ligado al cuidado) | Placebo ~+7 mil sin empleo; pre del placebo planas (vecinas no sirven: su ingreso venía subiendo desde antes) | **No se descarta** (la que más calza con el placebo) |
| **F. Abuelas dentro del placebo** | El placebo mezcla jóvenes sin hijos y mayores; que el empleo del grupo completo no suba no dice nada de las abuelas | **Abierta** |
| **G. Definición de "todas"** (entran y salen por edad) | Controla por edad, pero no hay placebo balanceado | **Abierta** |

Por qué el placebo puede subir en ingreso y no en empleo: si llegan o aparecen mujeres que trabajan en la misma proporción pero ganan más. Pero llegadas no cambian y el número de mujeres crece desde antes (sin salto), y el ingreso del placebo está plano hasta k = 2 → la evidencia **no confirma** composición.

## 4. Para la tesis

- **Empleo + meses:** un solo resultado coherente.
- **Ingreso:** aumenta a nivel UV, pero no se puede atribuir completo al jardín (sube también en mujeres sin hijos menores de 5). Siguiendo a la misma madre es chico e impreciso, compatible con el aumento que produciría el empleo.
- **Guion si preguntan por qué sube el placebo:** "Revisé si eran mudanzas y no: las llegadas no cambian. Quedan posibilidades que no puedo separar con estos datos (entradas al registro, abuelas, definición de la muestra por edad, algo del barrio). Separarlas es parte de los próximos pasos."

## 5. Estimaciones que faltarían (próximos pasos o RIS si alcanza)

| Prioridad | Estimación | Prueba | Qué se esperaría |
|---|---|---|---|
| 1 | Placebo **balanceado, cohorte fija por edad en 2014**, separado por tramo (18–34 / 40–49) | G, C, F | Si +7 mil se mantiene → no era definición ni entradas; si sube solo en 40–49 → abuelas |
| 2 | **Ingreso de las que no trabajaban en 2014** (con ceros; una línea en el 29) | A | Sube ≈ su empleo × sueldo de entrada |
| 3 | **Placebo con EF de mujer** (lento, como el 08a) | E vs composición | Barrio: sigue subiendo; composición: desaparece |
| Paper | EF de mujer solo madres que nunca se mudan | D | Ojo: condicionar en mudanzas posteriores puede sesgar |
