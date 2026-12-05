# Temas para conversar con los profes (extracción 23/11)

Solo hechos y preguntas abiertas. **Nada de esto está decidido.**

---

## 1. Placebo de ingreso y efecto fijo de mujer

### Lo que muestran los coeficientes

| | Madres (UV, 02) | Madres, EF de mujer (08a) | Placebo: nunca hijo menor de 5 (28) |
|---|---|---|---|
| Empleo | +0,97 pp*** | +0,51 pp (p = 0,06); bal +0,66** | +0,19 pp (no signif.) |
| Ingreso con ceros | +11.315*** | +1.285 (no signif., IC ≈ −3 a +6 mil) | +7.384*** |

Promedios k = 0–9 ponderados. El ingreso del placebo tiene una forma parecida a la de las madres (plano hasta k = 2, sube desde k = 3). Gráficos: `graficos/placebo_empleo.png`, `graficos/placebo_ingreso.png`.

### Cómo se conectan (para entenderlo)

- **A nivel UV**, el resultado es el **promedio** de las mujeres que viven en la UV ese año. Ese promedio sube si (i) las mismas mujeres ganan más, o (ii) cambian las mujeres que viven ahí. No distingue (i) de (ii).
- **El EF de mujer** sigue a la misma madre, así que mide solo (i). En empleo da lo mismo que a nivel UV (más chico, con la misma rampa). En ingreso casi no da nada.
- **El placebo** son mujeres que no pueden usar el jardín. Su empleo no se mueve, pero su ingreso promedio sí sube.

### Explicaciones posibles (no se pueden separar con estos datos)

- **(a)** Algo en las UV tratadas sube el ingreso promedio de todas las mujeres, aparte del cuidado infantil (por ejemplo, cambios en quiénes viven ahí). Esto explicaría las dos cosas a la vez: el placebo sube y el EF de mujer no.
- **(b)** El placebo no es "puro": incluye mujeres de 40 a 49 años, que pueden ser abuelas que cuidan nietos. El jardín también las liberaría a ellas.
- **(c)** El EF de mujer está atenuado (≈40% vive fuera de su UV fija en los k altos) y es impreciso. No descarta un efecto real en el ingreso.

### Preguntas para los profes

- ¿Cómo presentar el ingreso, dado el placebo?
- ¿Cuál de las tres explicaciones les parece más plausible? ¿Hay alguna forma de separarlas en el paper?

---

## 2. El punto agrupado k ≤ −5

### Qué es

Junta todos los años que están 5 o más años antes de la apertura. Como los datos parten en 2014, **solo lo aportan las cohortes 2019–2024** (84 UV), en los años 2014–2019. Un valor positivo **no** significa que las UV tratadas tengan más empleo (los EF de UV quitan los niveles). Significa que la brecha tratada − control **era mayor** 5 o más años antes que en k = −1, o sea que **venía bajando** antes de la apertura.

### Coeficientes estimados en k ≤ −5

| | Coef. | ee | t |
|---|---|---|---|
| Madres empleo (02) | +0,90 pp | 0,55 | 1,6 |
| Madres ingreso (02) | +4.122 | 6.365 | 0,6 |
| Todas empleo (28) | +1,30 pp | 0,46 | 2,8 |
| Placebo empleo (28) | +1,64 pp | 0,57 | 2,9 |
| Matrícula niños (03) | +0,42 pp | 1,12 | 0,4 |
| Fertilidad tuvo_hijo (01) | −0,08 pp | 0,18 | −0,4 |

Pre-tendencias de todas y placebo en empleo: p = 0,04 y 0,03 con k ≤ −5; **p = 0,92 y 0,55 sin él** (k = −4 a −2).

### Qué cohortes lo forman (datos crudos de tendencias, sin controles; `analisis/bin_k5_por_cohorte.py`)

Brecha tratada − control en los años de k ≤ −5, menos la brecha en k = −1, ponderada por observaciones:

| Cohorte | UV | Peso en el punto | Madres empleo | Todas empleo | Placebo empleo | Matrícula | Fertilidad |
|---|---|---|---|---|---|---|---|
| 2019 | 35 | ~11% | −0,1 | +0,2 | +0,2 | +1,2 | +0,4 |
| 2020 | 7 | ~3% | −5,2 | −5,5 | −5,9 | +0,4 | −0,8 |
| 2021 | 15 | ~17% | −1,1 | −0,8 | −0,8 | −1,7 | +0,8 |
| **2022** | **10** | **~46–50%** | **+2,8** | **+3,8** | **+4,7** | −0,4 | −0,2 |
| 2023 | 8 | ~16% | +4,5 | +3,6 | +3,5 | +4,3 | −0,8 |
| 2024 | 4 | ~6% | −0,8 | −0,7 | −1,4 | −1,4 | +0,2 |
| **Total crudo** | | | **+1,6** | **+2,1** | **+2,6** | +0,3 | −0,1 |
| **Sin 2022** | | | **+0,6** | **+0,5** | **+0,4** | +0,9 | +0,1 |

- **En lo laboral** (madres, todas y placebo), el punto viene sobre todo de la **cohorte 2022**: pesa la mitad, y sin ella el valor crudo cae a menos de la mitad o a un cuarto.
- **Ojo, lo de la tabla es el punto de pre-tendencia (antes de la apertura), no el efecto.** Sin la cohorte 2022, el punto k ≤ −5 queda más cerca de 0 (mejor). En el efecto post (k = 0–9), la cohorte 2022 pesa solo **3,1%** (aporta k = 0, 1 y 2, en 2022–2024), así que sacarla casi no puede mover el efecto principal (no está estimado; habría que correrlo en el RIS).
- **En matrícula y fertilidad no pasa:** la cohorte 2022 no tiene brecha.

### Lo que ya sabíamos de 2022 (resumen 16/11, sección 2)

- 2022 es el año del **cambio de cartografía** de las UV y del cambio de método del crosswalk (2022–2024 por coincidencia directa con los shapes; 2021 hacia atrás por "votación").
- `mueve24` en 2022 = ~27% (cuatro veces lo normal), igual en tratadas y control. Casi seguro son mudanzas falsas (cambia el código, no la casa).
- **Cohorte 2022:** 10 UV hasta 2021 y **11 desde 2022** (aparece una UV nueva); madres de la muestra 6.482 (2021) → 5.797 (2022). Es la única cohorte que pierde madres.
- **Cohorte 2023:** madres 2.612 (2021) → 3.646 (2022). Su k = −1 **es** 2022.
- La cohorte 2022 **abre justo en 2022** (k = 0 = año del cambio de cartografía; k = −1 = 2021, último año con "votación").

### Lo que NO calza del todo con "es solo 2022"

En la cohorte 2022, la brecha de empleo de las madres con el control **baja de a poco desde 2014**: 5,7 · 4,8 · 4,3 · 3,3 · 2,3 · 1,7 · 2,0 · 1,6 (2014–2021) · 1,3 (2022). La mayor parte de la baja ocurre **antes** de 2022, no como un salto en 2022. No sabemos si el crosswalk por votación (2021 hacia atrás) puede generar algo así. Tampoco sabemos por qué aparece en lo laboral y no en matrícula ni fertilidad.

### Preguntas abiertas

- ¿Puede la construcción de las UV (votación hacia atrás, cambio de cartografía en 2022) afectar de forma distinta a cohortes que abren justo en 2022–2023?
- ¿Qué hacer con k ≤ −5 en los gráficos y en la prueba de pre-tendencias? (**sin decidir**)
- Para el paper: estimar sin la cohorte 2022 (y/o 2023), o con `cambia_uv24_s22` / `mudanzas_2022.do` (pendientes del 16/11).

---

## 3. Número de mujeres en las UV tratadas

- `ln_n_mujeres` (todas y madres): las UV tratadas ganan mujeres respecto del control **de forma continua desde antes de la apertura** (≤−5: −16%, −4: −7%, −2: −1%, k = 3–6: +6–7%). No es un salto en la apertura.
- Las tasas de llegada y salida (solo cohortes 2018–2024) no cambian con la apertura.
- Preguntas: ¿cómo calzan las dos cosas? ¿Se abrieron jardines en barrios que estaban creciendo? ¿Tiene relación con el placebo de ingreso (hipótesis (a), cambios en quiénes viven en la UV)? No está demostrado.

---

## 4. Definición de la muestra "todas las mujeres" (do-file 28)

- **Cómo quedó:** mujeres v60 de **18 a 49 años cada año** (base de fertilidad sin el corte de edad en 2014). Entran al cumplir 18 y salen al cumplir 50: es como una "foto" de las mujeres de la UV cada año. Controla la edad promedio de la UV (`per_edad`).
- **Problema (Micaella, 24/11):** las entradas y salidas por edad confunden, porque mezclan el ciclo de vida con el efecto. Debería haber sido una cohorte fija por edad en 2014 (como fertilidad, 18–35 en 2014).
- **Qué estimaciones la usan:** solo el `28`: todas (empleo, ingreso, meses, tuvo_hijo, hijos menores de 5, número de mujeres, llegadas y salidas) y el **placebo** (nunca hijo menor de 5: empleo, ingreso). Ningún otro do-file de esta extracción (29–38 usan la muestra laboral, la de fertilidad 18–35 en 2014 o bases de niños).
- **La versión sin ese problema:** la **balanceada** del 28 (18–39 en 2014, los 11 años): un grupo fijo, sin entradas ni salidas. Empleo +1,02 pp, ingreso +8,1 mil, sin pre-tendencias. No hay placebo balanceado.
- Para el paper: rehacer "todas" y el placebo como cohorte fija por edad en 2014.

---

## 5. ¿Por qué entran madres a la muestra laboral después de 2014?

**Regla (acordada con los profes el 29/10):** una mujer está en la muestra si tiene un hijo menor de 5 en al menos un año 2014–2024. **Entra el primer año en que aparece en los datos** (aunque su hijo nazca después) y no sale porque el hijo crezca. Resultado: 816.836 madres; **52% ya está en 2014, 48% entra entre 2015 y 2024** (18 a 77 mil por año; picos en 2020: 56 mil y 2022: 77 mil).

**Razones por las que una madre "aparece" después de 2014:**
0. **Cumple 18.** El panel RSH/FPS se corta en 18–70 años **cada año** (`rsh_uv_panel_2014_2024.do`, líneas 93, 159, 223 y 281), antes de juntar los años. Una mujer con menos de 18 en 2014 aparece recién el año en que cumple 18; si tiene un hijo menor de 5 en algún año desde ahí, entra a la laboral ese año, aunque su hijo nazca después (el `keep if anio >= anio_hijo` del 09 está comentado). Los años en que tenía menos de 18 no cuentan para "tener un hijo menor de 5". No sabemos cuántas de las entradas son por esto (verificado en el código el 25/11).
1. **Se inscribe en el RSH después.** Sabido: la muestra de fertilidad, con edad fija (18–35 en 2014), también crece 31% por esto. Pico de 2020: inscripciones en el RSH durante la pandemia para recibir ayudas (IFE). Son entradas reales al registro.
2. **Se cambia desde una UV que no está en la muestra** (UV con jardín en 2014, fuera de `muestra_t1`) a una UV de la muestra.
3. **2022: reasignación de UV** por el cambio de cartografía. Mujeres que antes quedaban en una UV excluida pasan a una UV de la muestra. Debería pasar también al revés (salidas); el neto positivo sugiere que entran más de las que salen. **Pendiente entender por qué** (anotado el 16/11; conecta con la cohorte 2022 que pierde madres y la 2023 que gana).

**Lo que también sabemos (16/11):**
- Las que entran son más jóvenes (la edad promedio sube 0,8–0,9 años por año, no 1) y, en 2021–2022, con menos hijos.
- Entran en proporciones parecidas en tratadas y control (% tratadas 13,9% → 14,5%).
- "No salen" no quiere decir "están todos los años": pueden faltar años (no aparecen en el RSH o viven ese año en una UV excluida).
- La **balanceada** (madres de los 11 años) saca todas estas entradas: empleo +1,19 pp (más que la completa, +0,97).

**Números que tenemos (descriptivas del 16/11: `cohorte_anio`, `por_anio`, `n_anios_entrada`; agregados, no separan por razón):**

| Año | 2015 | 2016 | 2017 | 2018 | 2019 | 2020 | 2021 | 2022 | 2023 | 2024 |
|---|---|---|---|---|---|---|---|---|---|---|
| Madres que entran (laboral) | 34.965 | 22.679 | 42.338 | 37.989 | 36.121 | **56.472** | **48.815** | **77.013** | 18.097 | 17.767 |
| % de la muestra de ese año | 7,7 | 4,7 | 8,5 | 7,4 | 6,9 | **10,5** | **8,8** | **13,1** | 3,1 | 3,0 |
| Mujeres que entran (fertilidad, edad fija 18–35 en 2014) | 26.478 | 16.619 | 40.124 | 37.175 | 37.531 | **79.414** | **79.425** | **101.845** | 20.836 | 20.351 |
| % que cambia de UV ese año (laboral, `mueve24`) | — | — | 6,9 | 6,8 | 6,9 | **11,9** | **10,3** | **26,9** | 6,3 | 6,6 |

Total: 392.256 madres entran entre 2015 y 2024 (48%). En la muestra, 246.961 madres (30%) están los 11 años; en el panel completo de madres (todas las UV, antes de sacar las UV con jardín en 2014) el 57% está los 11 años (log del 09, 02/11).

**Lectura por años (indicativa, NO es una medición por razón):**
- **2023–2024 (crosswalk directo, sin cambio de cartografía): ~18 mil por año (3%).** Es la entrada "normal": inscripción en el RSH + mudanzas reales. Como referencia, ~18 mil × 10 años ≈ 180 mil (~46% de las entradas).
- **2020–2021: ~49–56 mil**, unos 27 mil más que en 2017–2019. Coincide con la inscripción en el RSH durante la pandemia (IFE). En fertilidad el salto es aún mayor (79 mil por año), así que no es solo de madres.
- **2022: 77 mil**, unos 38 mil más que en 2017–2019 (~10% de todas las entradas). Coincide con el cambio de cartografía (27% "cambia de UV" ese año).
- **2015–2019: 23–42 mil por año**, más que en 2023–2024. Son años con el crosswalk por votación y el paso de la FPS al RSH (2016). No se puede separar cuánto es inscripción nueva y cuánto es reasignación de UV.
- **57% vs 30% con los 11 años:** en el panel completo de madres, el 57% aparece todos los años; en la muestra de estimación, solo el 30%. La diferencia (~27 pp) son años en que la madre vive (o queda asignada) en una UV excluida → muestra que las razones 2 y 3 pesan bastante, no solo la inscripción en el RSH.

**Cómo medirlo exacto (para el paper, en el RIS, panel completo antes de `keep if muestra_t1 == 1`):** para cada madre en su primer año en la muestra, ver si el año anterior estaba en los datos: si no estaba → razón 1 (aparece en los datos); si estaba en una UV excluida → razón 2 o 3 (y si ese año es 2022 → probablemente 3).

**Para el paper:** contar en el RIS cuántas pasan de UV excluida a UV de la muestra en 2022 y al revés; separar las entradas por motivo (inscripción en el RSH vs cambio de UV).

---

## 6. Para la presentación: cómo mostrar "todas las mujeres"

- **Siempre decir exactamente la muestra:** "mujeres v60 de 18 a 49 años en cada año; entran al cumplir 18 y salen al cumplir 50; no es un grupo fijo". El placebo también es así.
- **Cuidado al compararla con las madres:** las diferencias entre "todas" y "madres" pueden venir de que las muestras se construyen distinto, no solo del jardín.
- La versión más limpia de "todas" es la **balanceada** (18–39 en 2014, los 11 años).
- Idea de Micaella para el paper: definir "todas" como todas las mujeres del RSH (o una cohorte fija por edad en 2014), sin entradas y salidas por edad.

---

## 7. La cohorte 2015 se comporta distinto (k altos)

- Los k = 8–9 solo los identifican las cohortes 2015 (k = 9: solo ella, 49 UV) y 2016. En varios resultados caen (ingreso EF de mujer 16/11: −11 / −29 mil; madres de 2014 en el 29: ingreso −4 / −15 mil, empleo k = 9 negativo).
- Datos crudos del 29: la cohorte 2015 queda **por debajo del control desde el primer año** (empleo −0,5 a −1,5 pp; ingreso −5 a −29 mil), mientras 2016–2018 suben.
- En la cohorte 2015, k = −1 = 2014: no hay años previos para revisar pre-tendencias (y en el 29, 2014 es el año que define los grupos).
- Antecedente: fechas por defecto de JUNJI (01/03/2015) en esta cohorte, arregladas con los paneles de transparencia. ¿Puede quedar algo? No medido.
- Pregunta: ¿cortar los gráficos en k = 7, o mostrar k = 8–9 con la advertencia? ¿Robustez sin la cohorte 2015 para el paper?

---

## 8. Empleo y momento del nacimiento (punto clave de Micaella, 24/11)

- **Ninguno de los dos métodos (nivel UV y EF de mujer) conecta el empleo con el momento en que la madre tuvo hijos.** El evento es la apertura del jardín, no el nacimiento. Lo que saca a las madres del trabajo es tener un hijo; el jardín solo puede ayudar a las que tienen un hijo menor de 5 cuando ya está abierto. Los coeficientes promedian a todas → se diluyen.
- Ejemplo (29): madres que trabajaban en 2014: empleo +0,30 pp (no significativo); EF de mujer solo se estimó para su ingreso (+3,1 mil, no significativo; +4,4 mil en años 0–4, p ≈ 0,09).
- Pregunta: ¿vale la pena un diseño alrededor del nacimiento (madres que tienen un hijo con y sin jardín abierto en su UV) para el paper?

---

## 9. Variables acumuladas a nivel UV: no sirven como medida del efecto

**Casos:** `nac_acum` (nacimientos acumulados), `es_madre` (16/11, sección 5.2 del resumen 20261116) y `ya_tuvo_2do` (24/11, bloque 4).

**El problema:**
- Una variable acumulada sube solo si nacen hijos. Entonces su efecto **debería ser la suma** de los efectos en el flujo (`tuvo_hijo`). No lo es:
  - `nac_acum` (16/11): k = 9 = +2,85 por 100, contra una suma de `tuvo_hijo` = −2,29.
  - `ya_tuvo_2do` (24/11, mujeres con 1 hijo antes de 2014): salta +0,55 en k = 0 y queda en +0,8 hasta k = 4, contra una suma del flujo de +0,16 y 0,00. Además, el flujo incluye 3°+ hijos, así que tendría que dar más, no menos.
- **Por qué (dos mecanismos):**
  1. **Diferencias de nivel que se suman:** si las tratadas tienen siempre un poco más (o menos) nacimientos que el control, el acumulado lo va sumando y parece una tendencia o un efecto. (`nac_acum`: pre-tendencias fuertes con EF de mujer, t ≈ 4,7.)
  2. **Stock que cada mujer trae:** a nivel UV es un promedio de las mujeres que están ese año. Si entran mujeres que ya tenían hijos, sube sin que nazca nadie.
- En `ya_tuvo_2do` las pre-tendencias están **limpias** (p = 0,86) y hay un **salto justo en la apertura** → el salto en k = 0 queda **sin explicar**. Lo estimado dice que la apertura no cambia el número de mujeres (ya venía creciendo) ni las mudanzas. Una tabla cruda de entradas a la muestra sugiere algo más de entradas después de abrir, pero no es una estimación y no cuadra del todo; solo es algo a revisar (resumen 20261123, bloque 4, pregunta 3).

**Regla usada:** fertilidad se mide con flujos (`tuvo_hijo` y por orden); el "número de hijos" se obtiene sumando los efectos del flujo (con la V). Las acumuladas, si se muestran, van al anexo con esta explicación.

**Pregunta para los profes:** ¿están de acuerdo con la regla? ¿Cómo mostrar la composición (entradas después de la apertura)?
