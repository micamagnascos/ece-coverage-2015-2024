# Traspaso de contexto: tesis de Micaella Magnasco

**Para:** Claude, en el Proyecto de Claude escritorio donde Micaella va a escribir la tesis.
**Desde:** Claude Code, donde se hizo el trabajo empírico entre septiembre y noviembre de 2026.
**Fecha:** 6 de noviembre de 2026. Los resultados vigentes son los de la extracción del 04/11/2026, presentados a los asesores el jueves 05/11.

Este documento reemplaza lo que el Proyecto sepa de antes. Si algo de una conversación antigua del Proyecto contradice esto, vale esto. Si algo de aquí contradice lo que Micaella te diga, vale lo que ella diga.

---

## 1. El proyecto en una página

**Título de trabajo (abstract MEA 2027, octubre 2026):** *New Kids on the Block? The Effects of Neighborhood Childcare Expansion on Maternal Employment and Fertility.*

**Equipo del abstract:** Pedro Carneiro (UCL), Andrés Hojman (PUC), Micaella Magnasco (PUC), Marigen Narea (PUC), Jorge Rodríguez (U. de los Andes). Los asesores con los que Micaella se reúne cada jueves son parte de este equipo (en las notas aparecen Pedro y Andrés). Confirma con ella quién es el profesor guía formal de la tesis.

**Nombre del estudio en el RIS:** "El impacto de los jardines infantiles en la fertilidad, participación laboral femenina, y desarrollo infantil en Chile".

**Pregunta.** ¿Abrir un jardín infantil público (JUNJI o Integra) en una unidad vecinal (UV) aumenta el empleo formal y los ingresos de las madres, y cambia la fertilidad?

**Motivación.** En Chile, la participación laboral femenina está estancada en torno a 50% y la tasa global de fecundidad cayó a 1,17, una de las más bajas del mundo (OCDE, 2025). Entre 2015 y 2024 se abrieron más de 700 jardines públicos nuevos para niños de 0 a 4 años. Es relevante para la discusión sobre sala cuna universal y el Sistema Nacional de Cuidados.

**Contribución.** Hay poca evidencia causal para América Latina, y casi todos los estudios de expansión de cobertura usan variación municipal, regional o agregada. Hasta donde sabemos, este es el primer estudio que combina aperturas de jardines georreferenciadas con datos administrativos individuales a nivel de unidad vecinal, una geografía mucho más fina que la comuna.

**Diseño en una frase.** Diferencias en diferencias con adopción escalonada (event study): se comparan UV que reciben su primer jardín público en distintos años con UV que nunca reciben uno. Se estima con Sun-Abraham, con las nunca tratadas como control. Es un efecto de intención de tratar (ITT) del acceso local, no del uso individual.

**Resultados en una frase.** La matrícula sube 3 puntos porcentuales de inmediato (34% a 37%); el empleo formal de las madres sube gradualmente, cerca de 1 punto (54,6% a 55,6%); el ingreso promedio de las madres en la UV sube 3,6%, pero ese aumento es mucho menor y no significativo al seguir a las mismas mujeres; no hay efecto significativo en fertilidad.

---

## 2. Datos

Todo el análisis individual se hace en el **RIS** (Registro de Información Social) del Ministerio de Desarrollo Social y Familia, un entorno seguro en computadores aislados del ministerio, al que se accede por concurso. Los datos no salen del RIS; solo salen resultados, una vez por semana y con revisión.

### Fuentes

| Fuente | Qué aporta | Años |
|---|---|---|
| **JUNJI** (transparencia, Ley 20.285) | Jardines de administración directa, VTF, alternativos; fecha de apertura, coordenadas | Bases 2015–2024; paneles establecimiento × año 1996–2023 |
| **Fundación Integra** (transparencia) | Jardines Integra; año de inicio, coordenadas | Listados 2015–2024 (corte noviembre); paneles 2001–2024 |
| **Shapefile de UV** (MDSF, julio 2023) | Límites de las UV, 6.877–6.887 UV | — |
| **RSH / FPS** (en RIS) | Universo de mujeres, UV de residencia, edad, vulnerabilidad (tramo de calificación socioeconómica) | FPS 2014–2015, RSH 2016–2024 |
| **Matrícula parvularia** (en RIS) | Matrícula de cada niño en educación parvularia | 2014–2025 (existe desde 2011) |
| **Registro Civil** (en RIS) | Nacimientos, vínculo madre-hijo | Sin límite |
| **Rentas (SII) y cotizaciones (AFC/pensiones)** (en RIS) | Empleo formal e ingreso anual | 2014–2024 |

Las variables de ingreso del RSH se descartaron como controles y como resultados (reunión 24/09).

### Construcción

1. **Jardines → UV** (fuera del RIS, en el repo): limpieza de JUNJI e Integra, spatial join de cada jardín a la UV donde cae su coordenada (GeoPandas), panel UV × año con el número de jardines. Quedan fuera 353 jardines JUNJI y 11 Integra sin coordenadas. Base final: `base_cobertura_cp.dta`.
2. **Geografía común: todo a límites de UV 2024.** Los códigos de UV del RSH cambian de cartografía en el tiempo. Hay un *crosswalk* que traduce cada código RSH de cada año a una UV 2024: de 2022 a 2024 por coincidencia directa con los shapes; de 2021 hacia atrás, por "votación" (dónde está la gente de ese código el año siguiente). En 2014–2015 (FPS) no hay UV confiable, así que se usa la UV de 2016 de la mujer.
3. **Paneles en el RIS:** panel mujer × año (RSH + nacimientos + matrícula de hijos + rentas + cotizaciones), al que se le pega el tratamiento de su UV. Las estimaciones principales colapsan a UV × año.

---

## 3. Tratamiento y muestras

### Tratamiento

- **`g1`:** año en que la UV recibe su primer jardín público (JUNJI o Integra). `g1 = 0` = nunca tratada.
- **Muestra de diseño (`muestra_t1`):** solo UV **sin** jardín en 2014. Las UV que ya tenían jardín en 2014 (2.394 UV) se excluyen: si no, la regresión las usaría como control ya tratado (el problema de Goodman-Bacon). Los asesores aprobaron esta exclusión.
- **Contraste:** 319 UV tratadas contra 4.174 nunca tratadas (4.493 UV en la muestra de diseño; universo 6.887).
- **k:** años desde la apertura (k = año − g1). Referencia k = −1. Ventana k = −5 a +9, con k ≤ −5 agrupado en un bin. Cifra central: promedio k = 0 a 7, porque k = 8 y 9 dependen de una o dos cohortes.

| Cohorte | 2015 | 2016 | 2017 | 2018 | 2019 | 2020 | 2021 | 2022 | 2023 | 2024 | Total |
|---|---|---|---|---|---|---|---|---|---|---|---|
| UV tratadas | 51 | 61 | 75 | 48 | 39 | 7 | 15 | 11 | 8 | 4 | 319 |

59% de las aperturas son de 2015–2017; solo 45 UV abren después de 2019. La cohorte 2015 tiene un solo año previo (2014).

### Población: v60

Mujeres del 60% más vulnerable (`v60`), la población elegible para jardines públicos. Se clasifica a cada mujer una vez, en su primer año con datos: con la FPS en 2014–2015 (puntaje ≤ 13.500) y con el tramo RSH ≤ 60 desde 2016.

### Muestras vigentes

| Muestra | Quiénes | Mujeres | Uso |
|---|---|---|---|
| **Laboral (madres)** | Mujeres v60 con algún hijo menor de 5 en algún año 2014–2024. **Entran desde el primer año en que aparecen** en los datos (aunque tengan el primer hijo después) y no salen después. Las madres nunca salen por edad. | 816.836 en UV de la muestra (30% observadas los 11 años) | Empleo e ingreso |
| **Fertilidad** | Mujeres v60 de **18 a 35 años en 2014** (edad fija, calculada hacia atrás desde su primer año), tengan o no hijos. % de nacimientos que concentra: SIN VERIFICAR (el "80%" del deck no tiene cálculo detrás; se calcula en el RIS, ver extraccion_corregido.md) | 1.022.069 (29,5% los 11 años) | `tuvo_hijo`, `nac_acum` |
| **Primera etapa** | Niños de 0 a 4 años, hijos de madres v60 | 4.422 UV, 45.788 UV-años | Matrícula |

La regla de entrada desde el primer año y la versión balanceada vienen de la reunión del 29/10: los asesores quieren sacar los cambios de composición de los efectos. La muestra de fertilidad 18–35 en 2014 se decidió el 02/11; falta que el profesor la confirme.

---

## 4. Estrategia empírica

### Marco metodológico

El marco explícito es **Baker, Callaway, Cunningham, Goodman-Bacon y Sant'Anna (2026), "Difference-in-Differences Designs: A Practitioner's Guide", *Journal of Economic Literature***. Micaella quiere entenderlo de verdad y seguir sus pasos, no citarlo de adorno.

- El estudio está en la **sección 5.2, "Staggered Treatment Adoption (G×T)"**: varias cohortes, cada una con su ATT(g,t). No en la 5.1 (un solo año de tratamiento).
- Notación: `g1` = G_i (cohorte), k = e = t − g, nunca tratadas = G_i = ∞.
- **Supuesto de tendencias paralelas: PT-GT-NEV** (solo nunca tratadas como comparación). La guía lo justifica (5.2.2): evita cambios de composición del grupo de comparación y evita usar unidades que pueden haber elegido su momento de tratamiento según resultados previos. El costo es menos precisión. La figura 8 de la guía usa NYT; usar NEV es una decisión, no un error, y hay que explicarla en la tesis.
- **Estimador: Sun y Abraham (2021)** (`eventstudyinteract` en Stata), sección 5.2.3, ecuaciones 28–29: β_(g,e) = ATT_never(g, g+e), regresión saturada con interacciones cohorte × tiempo de evento. Se promedia entre cohortes según su peso en cada k (5.2.4).
- **TWFE** con dummies de evento agrupadas se mantiene solo como referencia: con adopción escalonada usa como control a UV ya tratadas de otras cohortes (sección 5.3; Goodman-Bacon 2021; Sun y Abraham 2021).
- **Pre-tendencias** (5.1.2): las pruebas tienen poco poder (Roth, 2022); no rechazar no prueba tendencias paralelas. Lo recomendado es acotar violaciones con HonestDiD (Rambachan y Roth, 2023). Pendiente.

### Especificación principal

Y_ut = Σ_k β_k · 1[t − g1_u = k] + λ_u + λ_t + ε_ut, con interacciones cohorte × k (Sun-Abraham).

- Unidad: UV × año. Y_ut es el promedio de las mujeres (o niños) de la UV ese año.
- Efectos fijos de UV y de año. Errores estándar agrupados por UV.
- **Ponderado** por número de madres, mujeres o niños de la celda: es el efecto para la persona promedio, no para la UV promedio. Los asesores dijeron que solo importan los resultados ponderados.
- Laboral: controla la edad promedio de las madres de la UV-año.
- Amenaza principal: dónde se abren los jardines no es aleatorio (JUNJI e Integra priorizan por demanda o perfil socioeconómico). Los efectos fijos de UV absorben diferencias permanentes; los coeficientes previos muestran si las tendencias ya divergían.

### Tres versiones de cada resultado

| Versión | Unidad | UV de la mujer | Qué responde |
|---|---|---|---|
| **Principal** (`sa_w`) | UV-año, ponderado | La UV donde vive cada año | ¿Qué cambia en la UV? Incluye a quienes llegan o se van |
| **Balanceada** (`sa_w_bal`) | UV-año, ponderado | La UV donde vive cada año | Solo mujeres observadas los 11 años: saca la entrada al RSH, no las mudanzas |
| **EF de mujer** (`sa_indm`) | Mujer-año | **Fija**: la primera UV válida, antes de la apertura | Cada mujer contra sí misma. Saca la composición; las mudanzas y los errores de UV atenúan |

Además, EF de mujer balanceada. El documento de especificación de los asesores (`Fertility.pdf`) define la versión UV como principal y la de EF de mujer como robustez: el EF de mujer no resuelve la endogeneidad de dónde se abren los jardines, solo ayuda si preocupa la composición.

Reglas del EF de mujer: la mujer entra solo si se la observa antes de la apertura de su UV; si su primera UV ya tenía jardín en 2014, sale. Para quienes aparecen en 2014–2015, la UV fija es la de 2016.

### Variables de resultado

| Variable | Definición | Lectura del coeficiente |
|---|---|---|
| `tasa_matricula` | Proporción de niños de 0–4 (hijos de madres v60) con matrícula parvularia ese año, en cualquier jardín. Asignada por la UV de la madre | 0,029 = +2,9 pp. Matrícula **neta**: un niño que se cambia de jardín no la mueve |
| `empleo_formal` | 1 si la madre tiene algún ingreso formal en el año (renta imponible; si falta, cotizaciones) | pp. No mide intensidad ni empleo informal |
| `ingreso_rel` | 100 × ingreso anual con ceros / promedio de la muestra ese año | ≈ % del ingreso promedio. 1 punto ≈ $4.235 al mes |
| `ingreso_mes24` | El mismo ingreso, en pesos mensuales llevados al promedio de 2024. **No usa IPC** | Pesos "a ingresos de 2024" |
| `ln_ingreso` | Log del ingreso anual, solo con ingreso > 0 | ≈ %. Margen intensivo; la muestra puede cambiar con el tratamiento. No es salario (mezcla salario y meses) |
| `tuvo_hijo` | 1 si la mujer tuvo un hijo ese año | pp, sobre 5,9 nacimientos por 100 mujeres al año |
| `nac_acum` | Nacimientos acumulados desde el primer año observado | Hijos por mujer |

El ingreso incluye renta dependiente más ingreso independiente cuando hay ambos (arreglo del 27/10).

---

## 5. Problemas de datos encontrados y cómo se resolvieron

Estos arreglos explican por qué los resultados cambiaron entre extracciones. Para la tesis sirven para el capítulo de datos y para justificar decisiones. **No se presentan como errores a los asesores**: la regla de Micaella es mostrar avance; lo que está mal simplemente no se muestra.

1. **Cohorte 2015 falsa (resuelto 21/10).** En la base JUNJI, 84% de las aperturas de 2015 tenían fecha 01-03-2015: es el inicio del período de la fuente, no una apertura real. Con paneles establecimiento × año de transparencia (JUNJI 1996–2023, Integra 2001–2024) se comprobó que 427 de 444 de esos jardines ya funcionaban en 2014. Arreglo: año de apertura = primer año en que el jardín aparece en los paneles. Cohorte 2015: 179 → 51 UV; tratadas 447 → 319.
2. **Crosswalk de UV (resuelto 30/10).** La votación hacia atrás excluía del diccionario los códigos ambiguos y divididos, así que un mismo código RSH recibía UV 2024 distintas según el año y las mujeres "se mudaban" sin moverse. Mudanzas aparentes: 19–26% al año → 4–9%. UV tratadas con datos desde 2014: 241 → 299 de 319. La primera etapa bajó de +3,6 a +3,0 pp y el k = −2 dejó de ser significativo. Diagnóstico completo en `diagnostico_crosswalk_20261030.md`.
3. **Salto de 2022 (pendiente).** En 2022 cambia la cartografía y el método: 23% de las mujeres cambia de UV ese año, contra 4–9% en los demás. Es parecido en tratadas (25,9%) y control (26,3%), así que los efectos fijos de año deberían absorber buena parte. Mensaje acordado: "unificamos el método, mejoró, queda el salto de 2022, que requiere una revisión más profunda", sin más detalle.
4. **Puntaje FPS 2014–2015.** Hubo dudas sobre la variable; quedó en uso con el corte puntaje ≤ 13.500 para clasificar v60 en 2014–2015.
5. **Madres que salían por edad (resuelto 02–03/11).** Una versión anterior sacaba a las mujeres mayores de 49 aunque fueran madres. Ahora la muestra laboral no tiene corte de edad propio; solo rige el rango de 18 a 70 del panel base, común a todas las muestras (en la práctica casi ninguna madre llega a 70).
6. **Ingreso independiente (resuelto 27/10).** La renta imponible no incluía ingresos independientes; se sumaron.

---

## 6. Resultados vigentes (extracción 04/11/2026)

Promedio k = 0 a 7 salvo que se indique otra cosa. "Sig." = significativo al 5%.

### Tabla resumen

| Resultado | Versión | Media control | Efecto (k = 0–7) | EE | Pre-tendencias (p, con bin / sin bin k ≤ −5)¹ |
|---|---|---|---|---|---|
| Matrícula | Principal | 34,0% | **+3,0 pp** | 0,38 | 0,81 / 0,68 |
| Empleo formal | Principal | 54,6% | **+1,00 pp** | 0,28 | 0,15 / 0,58 |
| | Balanceada | 53,4% | **+1,21 pp** | 0,33 | 0,18 / 0,87 |
| | EF mujer* | 54,7% | +0,55 pp (IC −0,02 a 1,11) | 0,29 | 0,06 / 0,97 |
| | EF mujer balanceada* | 54,2% | **+0,69 pp** | 0,29 | 0,10 / 0,93 |
| Ingreso con ceros (%) | Principal | 99,6 | **+3,56** (≈ $15 mil/mes a ingresos de 2024) | 0,75 | 0,13 / 0,93 |
| | Balanceada | 101,6 | **+2,97** | 0,90 | 0,04 / 0,65 |
| | EF mujer* | 99,4 | +0,97 (no sig.) | 0,71 | 0,02 / 0,64 |
| | EF mujer balanceada* | 101,0 | +1,23 (no sig.) | 0,82 | 0,002 / 0,14 |
| Ln ingreso (%) | Principal | | **+2,65** | 0,87 | 0,20 / 0,15 |
| | Balanceada | | +1,47 (no sig.) | 1,18 | 0,20 / 0,18 |
| | EF mujer* | | +0,22 (no sig.) | 0,94 | 0,000 / 0,004 |
| Tuvo hijo (pp) | Principal | 5,9 | −0,13 (no sig.; IC −0,36 a +0,10) | 0,12 | 0,25 / 0,20 |
| | Balanceada | 5,8 | −0,14 | 0,14 | 0,27 / 0,22 |
| | EF mujer* | 5,9 | −0,13 | 0,12 | 0,013 / 0,006 |
| | EF mujer balanceada* | 6,1 | −0,21 | 0,13 | 0,009 / 0,006 |
| Nac. acumulados (hijos por 100 mujeres) | Principal | 0,38 hijos/mujer | +0,53 (no sig.) | 0,41 | 0,12 / 0,25 |
| | Balanceada | 0,41 | +0,26 | 0,33 | 0,94 / 0,87 |
| | EF mujer* | 0,37 | +0,25 | 0,25 | 0,000 / 0,012 |

¹ Las pruebas de pre-tendencias son las de la tabla de la extracción (algunas con promedio k = 0–9).
\* **Errores estándar provisorios**: en los modelos con EF de mujer, la variable de cluster quedó guardada como `float` y se fusionaron UV de códigos parecidos (≈1.600 clusters en vez de ≈4.400). Los coeficientes están bien; los EE se están reestimando. No afirmar significancia en el límite con estos EE.

### Primera etapa (matrícula)

- Salta en k = 0 (+2,7 pp) y se mantiene en torno a +3 pp hasta k = 7. Ningún coeficiente previo es significativo (p conjunta 0,81).
- De 34% a 37%, cerca de 9% de aumento, unos **3,6 niños más matriculados por UV** (3,0 pp × 117 niños por UV tratada).
- No depende de la cohorte 2015 (sin ella, +3,0 pp). En los datos crudos, la brecha tratadas − control pasa de −1,3 pp en k = −1 a +1,4 pp en k = 0.
- Es modesta en número de niños; la variable no ve a los niños que se cambian de otro jardín al nuevo.
- Para decirlo: *"Cuando abre el primer jardín en una unidad vecinal, la matrícula de los niños de 0 a 4 años sube 3 puntos porcentuales, de 34% a 37%. Sube el mismo año de la apertura y se mantiene."*

### Empleo

- Es el resultado **más robusto**: positivo y gradual en las cuatro versiones. Parte en 0,09 pp en k = 0 y llega a 2,2 pp en k = 7.
- La forma es distinta a la matrícula: la matrícula salta, el empleo crece de a poco.
- Sin pre-tendencias al sacar el bin k ≤ −5. Las cohortes grandes (2016, 2017, 2018) están planas antes y suben después, tanto las que parten bajo el control como sobre él, así que no parece convergencia.
- Con EF de mujer el efecto es cerca de 45% menor (+0,55 pp). Hay dos explicaciones que todavía no se pueden separar: **composición** (llegan a las UV tratadas madres que trabajan más, inflando la principal) o **atenuación** (con UV fija, una madre que se mudó o tiene mal asignada la UV cuenta como tratada sin serlo).
- El número de hijos menores de 5 por madre no cambia con la apertura.
- Para decirlo: *"Cuando abre el primer jardín en una unidad vecinal, el empleo formal de las madres vulnerables sube 1 punto porcentual, de 54,6% a 55,6%. El efecto parte en cero y crece gradualmente, hasta 2,2 puntos en el séptimo año."*

### Ingresos

- En la UV, el ingreso con ceros sube 3,6% (≈ $15 mil al mes a ingresos de 2024; ≈ $12 mil en pesos reales de 2024 por una cuenta aproximada con IPC). Con las mismas mujeres es cerca de 1% y no significativo. **Es el resultado más sensible a la especificación.**
- Ln ingreso: +2,65% solo en la principal. No se puede afirmar ni descartar que las madres que ya trabajaban ganen más.
- Cuenta aproximada: en la UV, entre un tercio y la mitad del aumento de ingreso se explica por más madres trabajando; con EF de mujer, casi todo.
- Las UV tratadas ganan cerca de 4–5% más mujeres que las control desde k = 3 (descriptivo). Pero ni la composición sola ni la dilución sola alcanzan a explicar la caída al pasar a EF de mujer; probablemente es una mezcla.
- **Cuidado al escribir:** que una versión sea significativa y otra no, no implica que sean distintas (Gelman y Stern, 2006); los intervalos se traslapan. No decir "el efecto desaparece" ni "cae significativamente". Decir "la estimación cae de 2,65% a 0,2%, pero los intervalos se traslapan".
- Frase acordada: *"Cuando abre el primer jardín, más madres entran al empleo formal, de a poco, y esto se ve en todas las versiones. El ingreso promedio de las madres de la UV también sube, pero ese aumento no es significativo al seguir a las mismas mujeres, así que todavía no podemos decir si las madres ganan más."*
- Niveles de referencia: en 2014, ingreso con ceros ≈ $165 mil al mes; madres con ingreso ≈ $300 mil (mediana ≈ $230 mil, mínimo $225 mil). `ingreso_mes24` no sirve para dar niveles iniciales.

### Fertilidad

- **No hay efecto significativo** en ninguna versión: −0,13 a −0,21 pp sobre 5,9 nacimientos por 100 mujeres al año. Se pueden descartar bajas mayores a cerca de 6% y alzas mayores a cerca de 2%.
- La natalidad cae a la mitad en el período (≈6 a ≈3 por 100 mujeres de 18–49) y tratadas y control caen igual.
- `nac_acum` es levemente positivo y no significativo. Las versiones con EF de mujer tienen pre-tendencias en las dos variables.
- Una variable acumulada casi no puede cumplir tendencias paralelas si las tasas anuales difieren en nivel: una brecha constante en la tasa se convierte en una línea con pendiente en el acumulado. Por eso la lectura principal es `tuvo_hijo`.
- Exploratorio: entre mujeres sin hijos antes de 2014, con EF de mujer, la tasa es cerca de 0,5 pp menor en k = 0–3, pero no se repite a nivel UV y aparece el mismo año de la apertura. No sostenerlo como resultado.
- Frase: *"No vemos un efecto significativo de la apertura en la fertilidad: en promedio, la tasa baja 0,13 puntos sobre una base de cerca de 6 nacimientos por 100 mujeres al año, y podemos descartar bajas mayores a cerca de 6%."*

### Balance en 2014

Las madres de UV tratadas y control son muy parecidas en 2014 (empleo 55,5% vs 55,8%; ingreso $296 vs $298 mil; edad 27,9 vs 28,1; diferencias estandarizadas ≤ 0,16). Lo que difiere es el tamaño: las UV tratadas son más grandes (5.332 vs 3.198 habitantes; diferencia estandarizada 0,44). Diferencias en diferencias no exige niveles iguales; las UV más grandes podrían tener otras tendencias, y ninguna estimación actual condiciona por tamaño.

### Puntos débiles conocidos (para la sección de limitaciones)

- **Bin k ≤ −5:** explica casi todos los rechazos de pre-tendencias en empleo e ingreso. Lo identifican solo las cohortes 2019 en adelante (84 UV), con sus años más antiguos (2014–2015, UV anclada a 2016). Va en dirección contraria a una tendencia previa al alza.
- **k = 8 y 9** dependen de las cohortes 2015 y 2016; por eso la cifra central es k = 0–7.
- **Cambios entre k mezclan efecto y composición de cohortes** (por ejemplo, de k = 6 a 7 sale la cohorte 2018).
- **Salto de 2022** en la asignación de UV.
- **Atenuación por mudanzas** en el EF de mujer, no cuantificada.
- **Regla de entrada asimétrica** en el EF de mujer (las tratadas deben aparecer antes de la apertura; las control, en cualquier año). La versión EF balanceada no tiene esta asimetría y da resultados parecidos.
- **Edad de los niños:** se mide como año − año de nacimiento (a diciembre), no al corte de matrícula de marzo.

---

## 7. Arreglos que faltan antes de la tesis

La tesis es una **versión preliminar de un paper** que el equipo quiere publicar. Para la tesis faltan solo los arreglos de esta lista (acordados el 05–06/11); el resto de los pendientes queda para el paper, después de presentar. **Los resultados de la sección 6 van a cambiar con estos arreglos**, sobre todo los de ingresos: al escribir, deja los números de ingresos como provisorios o con espacio para reemplazarlos.

1. **Describir mejor a las madres:** edades de los hijos, número de madres por cohorte, número de mujeres que se mudan de UV (2022 va a salir alto por el cambio de cartografía), número de observaciones en cada tiempo relativo k.
2. **Meses trabajados en el año:** la variable existe; hay que dejarla bien definida para que se entienda.
3. **Variables laborales con un solo estándar.** Quedan tres, todas en **pesos mensuales de 2024, deflactados por IPC**, y se dejan de usar `ingreso_rel`, `ingreso_mes24` y `ln_ingreso`:
   - **Empleo formal** (pp).
   - **Ingreso con ceros:** el ingreso promedio de todas las madres de la UV, contando con cero a las que no tienen ingreso.
   - **Ingreso de las que trabajan:** promedio solo entre las madres con ingreso formal. Ojo: su muestra puede cambiar con el tratamiento (si entran a trabajar madres de menores ingresos, baja el promedio).
   - Cada coeficiente se lee en pesos al mes; el porcentaje sobre la media del control se calcula aparte, solo para dar contexto.
4. **Fertilidad:** agregar el número de madres en la UV o un indicador "es madre" (1 si la mujer tiene algún hijo). Es una variable acumulada, como `nac_acum`, así que se muestra junto a `tuvo_hijo`, no en su reemplazo.
5. **Heterogeneidad por tamaño de la UV (o rural/urbana):** las UV chicas o rurales podrían estar diluyendo el efecto. Se separa la muestra según una característica de 2014, antes de cualquier apertura, y se estima por separado (tratadas grandes contra control grandes, y lo mismo en chicas). Como las tratadas son más grandes que las control, esto además compara UV de tamaño parecido. Comparar dos submuestras es sugerente, no una prueba formal de diferencia.
6. **Volver a correr los modelos con EF de mujer** con el cluster corregido (`gen double uv_fija`), y la primera etapa balanceada. Sin esto, los EE con EF de mujer siguen provisorios.
7. **HonestDiD** (Rambachan y Roth), al menos para empleo. Se hace fuera del RIS, con los coeficientes y matrices V ya extraídos.
8. **Confirmar con el profesor** la muestra de fertilidad (18 a 35 años en 2014).
9. **Decidir si entra el análisis de exposición** (sección 8) o queda para el paper.

**Para el paper, después de la tesis:**
- Robustez del diseño: Callaway-Sant'Anna; tendencias paralelas condicionales en el tamaño de la UV; si el año de apertura se predice con 2014; vecinas; UV con stock en 2014 como control; años 2011–2013.
- Medición: el salto de 2022 y el `24`.
- Escala y mecanismos: primera etapa directa, cupos, extensión horaria.
- Placebos y alcance: placebos, rural/urbana con límites urbanos oficiales, largo plazo.

## 8. Resultados anteriores, en curso y descartados

**Ya obtenidos, todavía no presentados:**
- **Exposición por edad del niño a la apertura** (extracción 28/10; diseño tipo Duflo por cohorte de nacimiento, no event study ni EF de niño): años matriculado entre 0 y 4. Nacidos después de la apertura: +0,146 (EE 0,028); de 1–2 años al abrir: +0,142 (0,026); de 3–4 años: +0,053 (0,016). N = 426.584 niños, 3.260 UV. La pregunta de Micaella es si los niños que pueden aprovechar más (expuestos más chicos) tienen efectos mayores; **no** reformularlo como "qué edad o nivel explica la matrícula". Micaella todavía no lo entiende del todo: revisarlo juntos antes de escribirlo.
- **Todas las mujeres v60** (no solo madres, `21_laboral_todas`, visto en el RIS el 30/10): misma forma que en madres, magnitudes menores (dilución esperada) y menos pre-tendencia en empleo. Por extraer.
- Versiones anteriores (antes de los arreglos) mostraron: la matrícula sube en todas las edades, más a los 2–3 años; los spillovers a UV vecinas no explican el tamaño de la primera etapa; las madres se mudan, pero no hacia UV que abren jardín. Estos números son de bases antiguas: usarlos solo después de confirmar con Micaella.

**En curso o pendientes (próximas semanas de RIS):**
- Reestimar los EF de mujer con el cluster corregido, y la primera etapa balanceada.
- `24`: EF de mujer con UV fija desde 2022 (para separar composición de atenuación).
- `23`: Callaway-Sant'Anna (`csdid`) como robustez, y una versión que use UV con jardines en 2014 como control (pedido 22/10).
- Vecinas: control limpio que excluye nunca tratadas adyacentes a tratadas (también en fertilidad).
- HonestDiD (Rambachan-Roth) fuera del RIS, con los coeficientes y matrices V extraídos.
- Años previos a 2014 (2011–2013) para más pre-periodos.
- Estandarizar las variables de ingreso (deflactar por IPC a pesos de 2024).
- Primera etapa en el 40% no vulnerable (debería dar cerca de 0).
- Pendientes de los asesores sin empezar: primera etapa directa (niño en EL jardín que abrió), origen de los niños en los jardines nuevos, jardines de extensión horaria, tendencias paralelas condicionales con covariables de la UV en 2014.

**Descartados (no proponerlos de nuevo):** meses trabajados, horas, trabajo autoreportado (`per_fic_trabaja`), ingresos del RSH, versiones "sin 2015" como resultado separado (quedan solo como chequeo), tendencias lineales por cohorte, y los resultados de antes de los arreglos de octubre.

**Inválidos en la extracción 04/11, no usar:** ln ingreso EF balanceado (estimaba otra variable), `nac_acum` por grupo de hijos previos con EF, primera etapa balanceada (dejaba fuera a las nunca tratadas), el placebo `hijos_pre2014` balanceado en k = 9.

---

## 9. Historia de decisiones con los asesores

| Fecha | Qué se decidió o pidió |
|---|---|
| 24/09 | Les gustó la primera etapa; no les preocupó el k = −2. Pidieron gráfico de brechas tratadas vs control y estimaciones ponderadas. Excluir UV ya tratadas en 2014 es correcto. Esa ronda, solo paneles UV. Se descartan ingresos del RSH. |
| 28/09 | Se adopta Baker et al. (JEL 2026) como marco. |
| ~08/10 | Tratamientos alternativos por stock inicial; muestras alternativas (fija, probabilidad de embarazo, 60% más vulnerable); estimación individual; mudanzas. |
| 15/10 | Mudanzas de 2022; centros de 2015; efectos por exposición según edad del niño; spillovers a vecinas; primera etapa en el 40% no vulnerable. |
| 22/10 | Años previos a 2014; base de cobertura nueva en todo; Callaway-Sant'Anna con UV que tenían jardín en 2014; todas las mujeres v60; fertilidad con restricción de vecinas. |
| 29/10 | Madres entran desde su primer año en los datos y no salen; versión balanceada a nivel de mujer; repensar la variable de fertilidad (conteo o acumulado). |
| 02/11 | Edad fija para fertilidad (Micaella propuso edad en 2014; el rango 18–35 falta que lo confirme el profesor). |
| 05/11 | Presentación con la extracción 04/11 (el deck `presentation_short_term.pdf`). Pídele a Micaella los comentarios de esa reunión: este documento no los tiene. |

---

## 10. Cómo trabaja Micaella (importante para escribir juntos)

- **Paso a paso.** Prefiere entender cada cosa antes de avanzar. Se confunde si llegan muchas cosas a la vez: una sección, un resultado, una decisión a la vez, explicando el porqué.
- **Quedarse en lo que muestran los coeficientes.** Conclusiones solo hasta donde llegan las estimaciones. Distinguir siempre entre "estimado", "cuenta aproximada" e "hipótesis". Antes de decir que algo falta o no se hizo, preguntar: muchas cosas se hicieron en semanas anteriores.
- **No proponer resultados descartados** (sección 8) ni nuevas estimaciones si no lo pide.
- **Magnitudes en palabras simples**, con el nivel de partida cuando ayuda ("de 54,6% a 55,6%"), sin formulaciones que hagan ver el efecto ridículamente chico (no le gustó "1 madre más de cada 100").
- **Solo resultados ponderados** como principales.
- **Para los asesores:** mostrar avance y lo que falta revisar; no confesar errores de código ni poner notas de "provisorio". Lo que está mal no se muestra. Nunca escribir algo falso.
- **Idioma:** las láminas para los asesores están en inglés, pero presenta en español. Los resúmenes de trabajo son en español. Pregúntale en qué idioma va la tesis.
- **Vocabulario:** prefiere "agrupadas" a "pooleadas". Edad 4 = "Transición" (JUNJI e Integra atienden hasta los 5 años; un efecto a los 4 no es "inesperado").
- **Texto propio vs. texto de IA:** en sus notas de conclusiones pidió solo lo que ella marca, sin texto extra de IA. Para la tesis, conviene preguntarle cuánto quiere que redactes tú y cuánto prefiere escribir ella con tu revisión.
- **Restricciones del RIS** (por si la escritura genera nuevas estimaciones): todo el código se tipea a mano en computadores aislados; nunca pedirle que pegue output; código Stata corto y simple, sin programas nuevos; una extracción por semana (máximo 50 elementos); las bases nuevas se construyen de noche. El trabajo de código sigue en Claude Code.

---

## 11. Literatura que ya aparece en el proyecto

- Baker, Callaway, Cunningham, Goodman-Bacon y Sant'Anna (2026), *JEL*: marco metodológico.
- Goodman-Bacon (2021): sesgo de TWFE con adopción escalonada.
- Sun y Abraham (2021): estimador principal.
- Callaway y Sant'Anna (2021): estimador de robustez (`csdid`).
- Roth (2022): poco poder de las pruebas de pre-tendencias.
- Rambachan y Roth (2023): HonestDiD.
- Gelman y Stern (2006): la diferencia entre significativo y no significativo no es significativa.
- Baker, Gruber y Milligan (2008); Havnes y Mogstad (2011); Hojman y López Boo (2022); Attanasio et al. (2024): cuidado infantil, oferta laboral materna y fertilidad.
- Bailey (Head Start), como referencia para el diseño de exposición.
- Duflo (2001), como referencia del diseño por cohorte de nacimiento.
- OCDE (2025): fecundidad y participación laboral en Chile.

Verificar referencias exactas antes de citarlas.

---

## 12. Archivos de apoyo recomendados para el Proyecto

| Archivo (en el repo) | Para qué |
|---|---|
| `RIS/20261104/resumen_resultados.md` | Detalle completo de los resultados vigentes, con tablas por k, "cómo decirlo" para cada gráfico y preguntas probables |
| `slides/presentation_short_term.pdf` | El deck presentado el 05/11 (inglés): estructura, gráficos y mensajes |
| `abstracts/MEA2027/Hojman-Andres-abstract.pdf` | Cómo el equipo presenta el paper (pregunta, contribución, diseño) |
| `Fertility.pdf` | Especificación escrita por los asesores (ecuaciones de fertilidad y empleo) |
| `docs/DiD_JEL.pdf` | Baker et al. (2026), el marco metodológico |
| `RIS/arreglos_20261030/diagnostico_crosswalk_20261030.md` | Si se escribe en detalle el capítulo de datos (crosswalk de UV) |
| `RIS/20261104/graficos/` | Gráficos de la extracción 04/11, por si se quieren discutir |

---

## 13. Preguntas para empezar con Micaella

1. ¿Qué tipo de tesis es (magíster, tesis-paper) y cuáles son las pautas formales de la universidad (largo, estructura, idioma, formato)?
2. ¿Quién es el profesor guía y qué espera del documento?
3. ¿Qué se comentó en la reunión del 05/11?
4. ¿Por qué capítulo quiere partir? Sugerencia: datos y diseño, porque están cerrados, y resultados al final, porque siguen llegando estimaciones.
5. ¿Escribe en LaTeX o en Word?
6. ¿Cuánto quiere que redactes tú y cuánto prefiere escribir ella con tu revisión?
