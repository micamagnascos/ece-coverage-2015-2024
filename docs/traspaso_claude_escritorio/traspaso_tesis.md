# Traspaso de contexto: tesis de Micaella Magnasco

**Para:** Claude, en el Proyecto de Claude escritorio donde Micaella va a escribir la tesis.
**Desde:** Claude Code, donde se hizo el trabajo empírico entre septiembre y noviembre de 2026.
**Fecha:** 6 de noviembre de 2026.

Este documento reemplaza lo que el Proyecto sepa de antes. Si algo de una conversación antigua del Proyecto contradice esto, vale esto. Si algo de aquí contradice lo que Micaella te diga, vale lo que ella diga.

> **Este traspaso NO incluye resultados, a propósito.** Las estimaciones todavía se están arreglando y los resultados finales llegan la próxima semana, en un segundo traspaso. Mientras tanto:
> - Escribe con Micaella las secciones previas: introducción, contexto institucional, revisión de literatura, datos, construcción de muestras y estrategia empírica.
> - **No escribas resultados, magnitudes ni conclusiones sobre efectos**, aunque los recuerdes de conversaciones antiguas del Proyecto: esos números están desactualizados.
> - Donde un texto necesite un resultado (por ejemplo, el último párrafo de la introducción), deja un marcador visible: **[RESULTADO PENDIENTE: …]**.
> - Si un archivo del Proyecto trae resultados (por ejemplo, el párrafo "Preliminary findings" del abstract de la MEA), no los uses.

---

## 1. El proyecto en una página

**Título de trabajo (abstract MEA 2027, octubre 2026):** *New Kids on the Block? The Effects of Neighborhood Childcare Expansion on Maternal Employment and Fertility.*

**Equipo del abstract:** Pedro Carneiro (UCL), Andrés Hojman (PUC), Micaella Magnasco (PUC), Marigen Narea (PUC), Jorge Rodríguez (U. de los Andes). Los asesores con los que Micaella se reúne cada jueves son parte de este equipo. Confirma con ella quién es el profesor guía formal de la tesis.

**La tesis es una versión preliminar de un paper** que el equipo quiere publicar. La tesis no tiene que resolver todo: hay una lista larga de pendientes para el paper (sección 7). En la tesis, esos pendientes pueden aparecer como limitaciones o trabajo futuro.

**Nombre del estudio en el RIS:** "El impacto de los jardines infantiles en la fertilidad, participación laboral femenina, y desarrollo infantil en Chile".

**Pregunta.** ¿Abrir un jardín infantil público (JUNJI o Integra) en una unidad vecinal (UV) aumenta el empleo formal y los ingresos de las madres, y cambia la fertilidad?

**Motivación.** En Chile, la participación laboral femenina está estancada en torno a 50% y la tasa global de fecundidad cayó a 1,17, una de las más bajas del mundo (OCDE, 2025). Entre 2015 y 2024 se abrieron más de 700 jardines públicos nuevos para niños de 0 a 4 años, y la tasa de asistencia neta (0 a 5 años) subió de 50% a 55%, a pesar de la pandemia. La pregunta es relevante para la discusión sobre sala cuna universal y el Sistema Nacional de Cuidados.

**Contribución.**
- Hay poca evidencia causal para América Latina sobre cuidado infantil y empleo materno.
- Casi todos los estudios de expansión de cobertura usan variación municipal, regional o agregada. Hasta donde sabemos, este es el primer estudio que combina aperturas de jardines georreferenciadas con datos administrativos individuales a nivel de unidad vecinal, una geografía mucho más fina que la comuna. Eso afina la medida de acceso local y da más variación para identificar.
- Todo viene de registros administrativos vinculados a nivel individual, sin autorreporte de encuestas.

**Diseño en una frase.** Diferencias en diferencias con adopción escalonada (event study): se comparan UV que reciben su primer jardín público en distintos años con UV que nunca reciben uno. Se estima con Sun-Abraham, con las nunca tratadas como control. Es un efecto de intención de tratar (ITT) del acceso local, no del uso individual.

---

## 2. Contexto institucional (para el capítulo de contexto)

- La educación parvularia en Chile tiene provisión mixta: **pública** (JUNJI, Fundación Integra, municipal/SLEP) y **privada** (subvencionada o pagada).
- Para los niños de 0 a 4 años, **JUNJI e Integra son los principales proveedores públicos**, y son el foco del estudio.
- JUNJI tiene jardines de administración directa, jardines VTF (vía transferencia de fondos, administrados por terceros, existentes desde mucho antes de 2015) y programas alternativos. Se excluyeron los programas que implican trabajo directo de las madres (educativo para la familia, jardín familiar) y los jardines estacionales.
- **Niveles:** sala cuna (0–1), nivel medio (2–3) y transición (4–5). JUNJI e Integra atienden hasta los 5 años, así que el nivel de transición (4 años) también es parte de su oferta; no tratarlo como "pre-kínder escolar".
- Los jardines públicos atienden a la población vulnerable; por eso la población del estudio es el 60% más vulnerable según el Registro Social de Hogares.

Las cifras de contexto (cobertura, número de jardines, participación laboral, fecundidad) deben verificarse con fuentes oficiales antes de citarlas.

---

## 3. Datos

Todo el análisis individual se hace en el **RIS** (Registro de Información Social) del Ministerio de Desarrollo Social y Familia: un entorno seguro, en computadores aislados del ministerio, al que acceden equipos de investigación seleccionados por concurso. Los datos no salen del RIS; solo salen resultados, una vez por semana y con revisión.

### Fuentes

| Fuente | Qué aporta | Años |
|---|---|---|
| **JUNJI** (solicitud de transparencia, Ley 20.285) | Jardines de administración directa, VTF y alternativos; fecha de apertura, coordenadas | Bases 2015–2024; paneles establecimiento × año 1996–2023 |
| **Fundación Integra** (transparencia) | Jardines Integra; año de inicio, coordenadas | Listados 2015–2024 (corte noviembre); paneles 2001–2024 |
| **Shapefile de UV** (MDSF, julio 2023) | Límites de las unidades vecinales (≈6.880 UV) | — |
| **FPS / RSH** (en RIS) | Universo de mujeres, UV de residencia, edad, vulnerabilidad (tramo de calificación socioeconómica) | FPS 2014–2015, RSH 2016–2024 |
| **Matrícula parvularia** (en RIS) | Matrícula de cada niño en educación parvularia | 2014–2025 (existe desde 2011) |
| **Registro Civil** (en RIS) | Nacimientos y vínculo madre-hijo | Sin límite |
| **Rentas (SII) y cotizaciones (seguro de cesantía y pensiones)** (en RIS) | Empleo formal e ingreso anual | 2014–2024 |

Las variables de ingreso del RSH se descartaron como controles y como resultados.

### Construcción

1. **Jardines → UV** (fuera del RIS): limpieza de JUNJI e Integra (incluye corregir los códigos de Integra que cambiaron con la creación de la región de Ñuble en 2018), spatial join de cada jardín a la UV donde cae su coordenada, y panel UV × año con el número de jardines. Quedan fuera 353 jardines JUNJI y 11 Integra sin coordenadas.
2. **Geografía común: todo a límites de UV 2024.** Los códigos de UV del RSH cambian de cartografía en el tiempo. Un *crosswalk* traduce cada código RSH de cada año a una UV 2024: de 2022 a 2024 por coincidencia directa con los shapes; de 2021 hacia atrás, por "votación" (a qué UV 2024 pertenece la gente de ese código el año siguiente). En 2014–2015 (FPS) no hay UV confiable, así que se usa la UV de 2016 de la mujer. Así, jardines y mujeres comparten una sola geografía en todos los años.
3. **Paneles en el RIS:** un panel mujer × año (RSH + nacimientos + matrícula de los hijos + rentas + cotizaciones), al que se le pega el tratamiento de su UV. Las estimaciones principales colapsan a UV × año.

### Problemas de datos resueltos (para el capítulo de datos)

1. **Fechas de apertura de JUNJI.** En la base JUNJI, 84% de las aperturas de 2015 tenían fecha 01-03-2015, que es el inicio del período de la fuente ("años parvularios 2015 a 2024"), no una apertura real. Con paneles establecimiento × año de otras solicitudes de transparencia (JUNJI 1996–2023, Integra 2001–2024) se comprobó que 427 de 444 de esos jardines ya funcionaban en 2014. **Arreglo:** el año de apertura es el primer año en que el jardín aparece en los paneles. La cohorte 2015 pasó de 179 a 51 UV, y el total de tratadas de 447 a 319.
2. **Crosswalk de UV.** En la votación hacia atrás, los códigos ambiguos o divididos quedaban fuera del diccionario, así que un mismo código RSH recibía UV 2024 distintas según el año y aparecían mudanzas falsas. **Arreglo:** todos los códigos entran al diccionario. Las mudanzas aparentes bajaron de 19–26% al año a 4–9%, y las UV tratadas con datos desde 2014 subieron de 241 a 299 de 319.
3. **Ingreso independiente.** La renta imponible no incluía ingresos independientes; se suman cuando existen.
4. **Madres y edad.** La muestra laboral no tiene un corte de edad propio: las madres no salen al pasar los 49. Solo rige el rango de 18 a 70 años del panel base (RSH/FPS), común a todas las muestras; en la práctica casi ninguna madre llega a 70.

**Limitación que queda:** en 2022 cambia la cartografía y 23% de las mujeres cambia de UV ese año, contra 4–9% en los demás. Es parecido en tratadas y control, así que los efectos fijos de año deberían absorber buena parte, pero sigue en revisión. Al escribirlo: "unificamos el método de asignación de UV; queda un salto en 2022 por el cambio de cartografía, que requiere una revisión más profunda", sin más detalle.

---

## 4. Tratamiento y muestras

### Tratamiento

- **`g1`:** año en que la UV recibe su primer jardín público (JUNJI o Integra). `g1 = 0` = nunca tratada.
- **Muestra de diseño:** solo UV **sin** jardín en 2014. Las 2.394 UV que ya tenían jardín en 2014 se excluyen: si no, la regresión las usaría como control ya tratado (el problema de Goodman-Bacon). Los asesores aprobaron esta exclusión.
- **Contraste:** 319 UV tratadas contra 4.174 nunca tratadas (4.493 UV en la muestra de diseño).
- **Tiempo relativo k:** años desde la apertura (k = año − g1). Referencia k = −1. Ventana k = −5 a +9, con k ≤ −5 agrupado en un bin.

| Cohorte | 2015 | 2016 | 2017 | 2018 | 2019 | 2020 | 2021 | 2022 | 2023 | 2024 | Total |
|---|---|---|---|---|---|---|---|---|---|---|---|
| UV tratadas | 51 | 61 | 75 | 48 | 39 | 7 | 15 | 11 | 8 | 4 | 319 |

59% de las aperturas son de 2015–2017; solo 45 UV abren después de 2019. La cohorte 2015 tiene un solo año previo (2014). Los k altos (8 y 9) los identifican solo las cohortes 2015 y 2016, y el bin k ≤ −5 solo las cohortes 2019 en adelante.

### Población: v60

Mujeres del 60% más vulnerable (`v60`), la población elegible para jardines públicos. Cada mujer se clasifica una vez, en su primer año con datos: con la FPS en 2014–2015 y con el tramo RSH ≤ 60 desde 2016.

### Muestras

| Muestra | Quiénes | Uso |
|---|---|---|
| **Laboral (madres)** | Mujeres v60 con algún hijo menor de 5 en algún año 2014–2024. **Entran desde el primer año en que aparecen** en los datos (aunque tengan el primer hijo después) y no salen después | Empleo e ingresos |
| **Fertilidad** | Mujeres v60 de **18 a 35 años en 2014** (edad fija), tengan o no hijos | Nacimientos |
| **Primera etapa** | Niños de 0 a 4 años, hijos de madres v60 | Matrícula |

- La regla de entrada desde el primer año viene de la reunión del 29/10: los asesores quieren sacar los cambios de composición de los efectos.
- La muestra de fertilidad con edad fija se decidió el 02/11; falta que el profesor confirme el rango.
- La descripción detallada de las madres (edades de los hijos, madres por cohorte, mudanzas, observaciones por k) está entre los arreglos de esta semana (sección 7). Los números de tamaño de muestra se entregan con los resultados.

---

## 5. Estrategia empírica

### Marco metodológico

El marco explícito es **Baker, Callaway, Cunningham, Goodman-Bacon y Sant'Anna (2026), "Difference-in-Differences Designs: A Practitioner's Guide", *Journal of Economic Literature***. Micaella quiere entenderlo de verdad y seguir sus pasos, no citarlo de adorno.

- El estudio está en la **sección 5.2, "Staggered Treatment Adoption (G×T)"**: varias cohortes, cada una con su ATT(g,t). No en la 5.1 (un solo año de tratamiento).
- Notación: `g1` = G_i (cohorte), k = e = t − g, nunca tratadas = G_i = ∞.
- **Supuesto de tendencias paralelas: PT-GT-NEV** (solo las nunca tratadas como comparación). La guía lo justifica (5.2.2): evita cambios de composición del grupo de comparación y evita usar unidades que pueden haber elegido su momento de tratamiento según resultados previos. El costo es menos precisión. La figura 8 de la guía usa NYT; usar NEV es una decisión, no un error, y hay que explicarla en la tesis.
- **Estimador: Sun y Abraham (2021)** (`eventstudyinteract` en Stata), sección 5.2.3, ecuaciones 28–29: β_(g,e) = ATT_never(g, g+e), con una regresión saturada de interacciones cohorte × tiempo de evento. Los efectos se promedian entre cohortes según su peso en cada k (5.2.4).
- **TWFE** con dummies de evento agrupadas queda solo como referencia: con adopción escalonada usa como control a UV ya tratadas de otras cohortes (sección 5.3; Goodman-Bacon, 2021; Sun y Abraham, 2021).
- **Pre-tendencias** (5.1.2): las pruebas tienen poco poder (Roth, 2022) y no rechazar no prueba tendencias paralelas. Lo recomendado es acotar violaciones con HonestDiD (Rambachan y Roth, 2023), que se va a hacer para la tesis.

### Especificación principal

Y_ut = Σ_k β_k · 1[t − g1_u = k] + λ_u + λ_t + ε_ut, con interacciones cohorte × k (Sun-Abraham).

- Unidad: UV × año. Y_ut es el promedio de las mujeres (o niños) de la UV ese año.
- Efectos fijos de UV y de año. Errores estándar agrupados por UV.
- **Ponderado** por número de madres, mujeres o niños de la celda: es el efecto para la persona promedio, no para la UV promedio. Los resultados principales son los ponderados.
- La especificación laboral controla la edad promedio de las madres de la UV-año.
- **Amenaza principal:** dónde se abren los jardines no es aleatorio (JUNJI e Integra pueden priorizar por demanda o perfil socioeconómico). Los efectos fijos de UV absorben diferencias permanentes, y los coeficientes previos a la apertura muestran si las tendencias ya divergían.
- **Balance en 2014 (cualitativo):** las madres de UV tratadas y control son parecidas en empleo, ingreso y edad; la diferencia es el tamaño, porque las UV tratadas son más grandes. Diferencias en diferencias no exige niveles iguales, solo tendencias paralelas. La tabla con números va con los resultados.

### Tres versiones de cada resultado

| Versión | Unidad | UV de la mujer | Qué responde |
|---|---|---|---|
| **Principal** | UV-año, ponderado | La UV donde vive cada año | ¿Qué cambia en la UV? Incluye a quienes llegan o se van |
| **Balanceada** | UV-año, ponderado | La UV donde vive cada año | Solo mujeres observadas los 11 años: saca la entrada al RSH, no las mudanzas |
| **EF de mujer** | Mujer-año | **Fija**: la primera UV válida, antes de la apertura | Cada mujer contra sí misma. Saca la composición; las mudanzas y los errores de UV atenúan |

- Además hay una versión con EF de mujer balanceada.
- El documento de especificación de los asesores (`Fertility.pdf`) define la versión UV como principal y la de EF de mujer como robustez: el EF de mujer no resuelve la endogeneidad de dónde se abren los jardines, solo ayuda si preocupa la composición.
- **Reglas del EF de mujer:** la mujer entra solo si se la observa antes de la apertura de su UV; si su primera UV ya tenía jardín en 2014, sale. Para quienes aparecen en 2014–2015, la UV fija es la de 2016. La regla de entrada no es igual para tratadas (deben aparecer antes de la apertura) y control (pueden aparecer en cualquier año); la versión balanceada no tiene esta asimetría.

### Variables de resultado (definición final para la tesis)

| Variable | Definición |
|---|---|
| **Matrícula** | Proporción de niños de 0 a 4 años, hijos de madres v60, con matrícula parvularia ese año en cualquier jardín. Se asigna por la UV de la madre. Mide matrícula **neta**: un niño que se cambia de otro jardín al nuevo no la mueve |
| **Empleo formal** | 1 si la madre tiene algún ingreso formal en el año (renta imponible; si falta, cotizaciones). No mide intensidad ni empleo informal |
| **Meses trabajados** | Meses con ingreso formal en el año (definición en ajuste esta semana) |
| **Ingreso con ceros** | Ingreso promedio de todas las madres de la UV, contando con cero a las que no tienen ingreso. Pesos mensuales de 2024, deflactados por IPC |
| **Ingreso de las que trabajan** | Ingreso promedio solo entre las madres con ingreso formal. Pesos mensuales de 2024 (IPC). Su muestra puede cambiar con el tratamiento: si entran a trabajar madres de menores ingresos, baja el promedio aunque nadie gane menos |
| **Tuvo un hijo** | 1 si la mujer tuvo un hijo ese año. Es la lectura principal de fertilidad |
| **Es madre / número de madres** | 1 si la mujer tiene algún hijo (en ajuste esta semana). Es acumulada: si las tasas de natalidad de tratadas y control difieren un poco en nivel, la brecha crece sola. Por eso se muestra junto a "tuvo un hijo", no en su reemplazo |

Las variables de ingreso antiguas (`ingreso_rel`, `ingreso_mes24`, `ln_ingreso`) **ya no se usan**. Si aparecen en conversaciones antiguas del Proyecto, ignóralas.

Un resultado de fertilidad en el año de la apertura (k = 0) casi no puede responder, porque la mayoría de esos nacimientos se concibieron antes.

### Limitaciones del diseño (para escribir desde ya)

- ITT del acceso local: no mide el efecto en quienes usan el jardín.
- Matrícula neta: no ve a los niños que se cambian de jardín.
- No se observa el empleo informal.
- La UV de 2014–2015 se aproxima con la de 2016.
- Salto de 2022 en la asignación de UV.
- Las mudanzas atenúan la versión con EF de mujer.
- Los k altos y el bin k ≤ −5 dependen de pocas cohortes.
- La edad de los niños se mide como año − año de nacimiento, no al corte de matrícula de marzo.

---

## 6. Historia de decisiones con los asesores

| Fecha | Qué se decidió o pidió |
|---|---|
| 24/09 | Excluir UV con jardín en 2014 es correcto. Estimaciones ponderadas. Se descartan ingresos del RSH. |
| 28/09 | Se adopta Baker et al. (JEL 2026) como marco. |
| ~08/10 | Tratamientos alternativos por stock inicial; muestras alternativas (fija, probabilidad de embarazo, 60% más vulnerable); estimación individual; mudanzas. |
| 15/10 | Mudanzas de 2022; centros de 2015; efectos por exposición según la edad del niño; spillovers a vecinas; primera etapa en el 40% no vulnerable. |
| 22/10 | Años previos a 2014; Callaway-Sant'Anna con UV que tenían jardín en 2014; todas las mujeres v60; fertilidad con restricción de vecinas. |
| 29/10 | Madres entran desde su primer año en los datos y no salen; versión balanceada a nivel de mujer; repensar la variable de fertilidad. |
| 02/11 | Edad fija para la muestra de fertilidad. |
| 05/11 | Reunión con la extracción del 04/11. De ahí sale la lista de arreglos para la tesis (sección 7). |

---

## 7. Qué falta antes de la tesis y qué queda para el paper

**Arreglos de esta semana (cambian los resultados que llegarán):**
1. Describir mejor a las madres: edades de los hijos, madres por cohorte, mujeres que se mudan, observaciones por k.
2. Meses trabajados, bien definidos.
3. Variables laborales en un solo estándar: pesos mensuales de 2024 por IPC.
4. Fertilidad: indicador "es madre" o número de madres en la UV.
5. Heterogeneidad por tamaño de la UV (o rural/urbana), separando con una característica de 2014.
6. Errores estándar corregidos en los modelos con EF de mujer.
7. HonestDiD para acotar violaciones de tendencias paralelas.
8. Confirmar con el profesor la muestra de fertilidad.
9. Decidir si entra el análisis de exposición por edad del niño a la apertura (diseño por cohorte de nacimiento, tipo Duflo).

**Para el paper (en la tesis, como trabajo futuro):**
- Robustez del diseño: Callaway-Sant'Anna; tendencias paralelas condicionales en el tamaño de la UV; si el año de apertura se predice con características de 2014; control limpio sin UV vecinas a las tratadas; UV con jardines en 2014 como control; años 2011–2013 para más pre-periodos.
- Medición: el salto de 2022; UV fija desde 2022; cuantificar las mudanzas.
- Escala y mecanismos: matrícula en el jardín que abrió y origen de esos niños; cupos como intensidad; jardines de extensión horaria; quiénes usan los jardines nuevos y qué cuidado reemplazan.
- Placebos y alcance: primera etapa en el 40% no vulnerable; rural/urbana con límites urbanos oficiales; heterogeneidad entre madres y barrios; efectos de largo plazo en madres y niños.

**Descartados (no proponerlos de nuevo):** horas trabajadas, trabajo autorreportado del RSH, ingresos del RSH, tendencias lineales por cohorte, versiones "sin 2015" como resultado separado, y cualquier resultado anterior a los arreglos de octubre y noviembre.

---

## 8. Cómo trabaja Micaella (importante para escribir juntos)

- **Paso a paso.** Prefiere entender cada cosa antes de avanzar. Una sección o una decisión a la vez, explicando el porqué; muchas cosas juntas la confunden.
- **Sin inventar.** No inventar números, cifras de contexto ni referencias. Si algo no está en este documento o en los archivos del Proyecto, preguntar.
- **Precisión al describir.** Distinguir siempre entre lo estimado, una cuenta aproximada y una hipótesis. Antes de decir que algo falta o no se hizo, preguntar: muchas cosas se hicieron en semanas anteriores.
- **No proponer lo descartado** (sección 7) ni nuevas estimaciones si no lo pide.
- **Idioma:** las láminas para los asesores están en inglés; ella presenta y trabaja en español. Pregúntale en qué idioma va la tesis.
- **Vocabulario:** "agrupadas", no "pooleadas". Edad 4 = "Transición".
- **Frente a los asesores:** se muestra avance y lo que falta revisar; no se escriben confesiones de errores de código ni notas de "provisorio". Nunca escribir algo falso.
- **Texto propio vs. texto de IA:** en sus notas pidió solo lo que ella marca, sin texto extra de IA. Pregúntale cuánto quiere que redactes tú y cuánto prefiere escribir ella con tu revisión.
- El código y las estimaciones se hacen en Claude Code; aquí se escribe.

---

## 9. Literatura que ya aparece en el proyecto

**Cuidado infantil, empleo materno y fertilidad**
- Baker, Gruber y Milligan (2008)
- Havnes y Mogstad (2011)
- Hojman y López Boo (2022)
- Attanasio et al. (2024)
- OCDE (2025), sobre fecundidad y participación laboral en Chile

**Métodos**
- Baker, Callaway, Cunningham, Goodman-Bacon y Sant'Anna (2026), *JEL*: marco metodológico
- Goodman-Bacon (2021): sesgo de TWFE con adopción escalonada
- Sun y Abraham (2021): estimador principal
- Callaway y Sant'Anna (2021): estimador de robustez
- Roth (2022): poco poder de las pruebas de pre-tendencias
- Rambachan y Roth (2023): HonestDiD
- Gelman y Stern (2006): la diferencia entre significativo y no significativo no es en sí significativa
- Duflo (2001) y los trabajos de Bailey sobre Head Start: referencias para el diseño de exposición por cohorte

La revisión de literatura está por construir. Ayuda a Micaella a ampliarla (evidencia de América Latina y Chile sobre sala cuna y jardines, estudios con variación geográfica fina, efectos sobre fertilidad), pero **verifica cada referencia** antes de citarla y marca las que no puedas confirmar.

---

## 10. Archivos de apoyo para el Proyecto

| Archivo (en el repo) | Para qué |
|---|---|
| `abstracts/MEA2027/Hojman-Andres-abstract.pdf` | Cómo el equipo presenta el paper (pregunta, contribución, diseño). **Ignorar el párrafo "Preliminary findings"** |
| `Fertility.pdf` | Especificación escrita por los asesores |
| `docs/DiD_JEL.pdf` | Baker et al. (2026), el marco metodológico |
| `docs/respuesta_transparencia_junji_2026.md` | Fuentes de los paneles de transparencia (capítulo de datos) |
| `RIS/arreglos_20261030/diagnostico_crosswalk_20261030.md` | Solo si se escribe en detalle la asignación de UV |

No subir todavía el deck de las reuniones ni los resúmenes de resultados: tienen resultados que van a cambiar.

---

## 11. Preguntas para empezar con Micaella

1. ¿Qué tipo de tesis es y cuáles son las pautas formales de la universidad (largo, estructura, idioma, formato)?
2. ¿Quién es el profesor guía y qué espera del documento?
3. ¿Escribe en LaTeX o en Word?
4. ¿Por qué sección quiere partir? Sugerencia: contexto institucional y datos, que están cerrados.
5. ¿Cuánto quiere que redactes tú y cuánto prefiere escribir ella con tu revisión?
