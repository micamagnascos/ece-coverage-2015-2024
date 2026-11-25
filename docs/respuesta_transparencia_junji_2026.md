# Respuesta de JUNJI a la solicitud de transparencia (SAIP AJ010T0006789)

*Oficio N° 1823 del 23/10/2026. Archivos en `Trabajo Desafíos/solicitud transparencia/Respuesta_a_su_solicitud_de_información_AJ010T0006789/`. Resumen hecho el 26/10/2026.*

## En una línea

JUNJI respondió las dos preguntas, pero de forma parcial:
- **Pregunta 1 (focalización):** la metodología existe recién desde **septiembre de 2025**, solo para **inversión en infraestructura**, y los resultados vienen a nivel comunal y solo de 2025.
- **Pregunta 2 (listas de espera):** entregaron la lista de espera por jardín y nivel 2024–2026, pero **solo de JUNJI, sin Integra**.

## Qué llegó

| Archivo | Qué es |
|---|---|
| `Oficio_1823_SAIP_AJ010T0006789.pdf` | La respuesta (4 págs.) |
| `Resolucion_Exenta_1029_2025.pdf` | Resolución que aprueba la Metodología de Focalización Territorial (22/09/2025) |
| `Anexo_Resolucion_Exenta_1029_2025.pdf` | La metodología completa (59 págs., 4 capítulos) |
| `Minuta_Herramientas_de_Focalizacion_Territorial_JUNJI_1709.pdf` | Minuta del 17/09/2026 sobre la evolución de la metodología |
| `Ranking_IBEP.pdf` | Ranking de comunas según el IBEP, en PDF (no Excel) |
| `Lista_Espera.xlsx` | Lista de espera por jardín, nivel y año (10.489 filas) |

---

## Pregunta 1: Metodología de Focalización Territorial

| Lo que pedí | Lo que respondieron | ¿Completo? |
|---|---|---|
| a) Indicadores, variables y fuentes | Población INE 0–3 (proyección 2017), matrícula JUNJI e Integra 2024, lista de espera SIM, capacidad reconocida, salas faltantes, % de niños en el 60% más vulnerable del RSH, índice de vulnerabilidad de JUNAEB (IVM), n° de viviendas, distancia mediana de postulantes a su jardín | Sí |
| b) Ponderaciones | Población/demanda 50%, vulnerabilidad 30%, geografía 20%, con variables estandarizadas en z-score. **Pero** más adelante el texto dice "a todas se le asigna un peso igual a 1/N" | A medias: se contradice |
| c) Unidad territorial | Comuna (las 345), con rankings urbano, mixto y rural. Por debajo de la comuna se calcula proyecto por proyecto (metodología del Ministerio de Desarrollo Social) | Sí |
| d) Años de aplicación | **Existe solo desde el 22/09/2025.** Antes, JUNJI "no disponía de una metodología de focalización territorial" | Sí (dato clave) |
| e) Cómo se usa para abrir, ampliar o cerrar | Solo para **inversión en infraestructura**, no para gestionar cobertura. No explican ninguna regla de decisión | No: lo esquivan |
| f) Resultados 2024, 2025 y 2026 | Solo el ranking IBEP de septiembre de 2025, a nivel comunal. Nada de 2024 ni de 2026 | Parcial |

### Lo más importante del anexo

**Cap. I: IBEP (Índice de Brecha en Educación Parvularia)**
- Ranking de las 345 comunas para niños de 0 a 3 años 11 meses. Primeros lugares: Santiago (81,4), Puente Alto, Antofagasta, Maipú y San Bernardo.
- Distingue **brecha visible** (lista de espera, donde hay oferta) de **brecha oculta** (niños sin cobertura que no postulan porque no hay oferta cerca) (§3.2). Es la misma distinción que usamos para Desafíos.
- **Debilidades que destacamos:**
  - es comunal y no ve diferencias dentro de la comuna;
  - usa población INE 2017;
  - las ponderaciones se contradicen;
  - existe solo desde 2025;
  - es solo para infraestructura.

**Cap. II: Isócronas**
- Geocodificaron 272 mil postulantes del SIM entre 2023 y 2025.
- En zona urbana, un radio de **2,8 km como máximo cubre cerca del 73% de los postulantes**. En zona rural usan otro método (percentil 66 de la distancia entre viviendas y jardines, con un tope de 5 km).

**Cap. III: Proyección de la población de 0 a 3 años hasta 2040.** Contexto de caída de la natalidad.

**Cap. IV: Factor de predisposición a asistir ("demanda de interés")**
- Es una regresión logística multinivel combinada con XGBoost.
- Cita la CASEN 2024: el 55% de los menores de 6 años del decil más pobre no asiste a educación parvularia, contra el 36% en el decil más rico.

**Minuta (17/09/2026):** la metodología se está reemplazando por un "Instrumento de Gestión y Planificación de la Cobertura Institucional". Ese instrumento incorporará el Censo 2024 y **las listas de espera comunales** en el factor de demanda. Todavía no está formalizado.

---

## Pregunta 2: Listas de espera

| Lo que pedí | Lo que respondieron | ¿Completo? |
|---|---|---|
| a) Lista de espera por jardín y nivel 2024–2026, con código, nombre, comuna, modalidad, nivel, año, fecha de corte y n° de niños | `Lista_Espera.xlsx` con todos esos campos | Sí |
| b) Si no había listas: postulaciones, capacidad, matrícula y cupos | No lo mandaron, porque sí había listas | No aplica (capacidad y matrícula las sacamos de otras bases) |
| c) Anonimizado y en Excel | Sí | Sí |

| Año | Sistema | Corte | Niños | Jardines |
|---|---|---|---|---|
| 2024 | SIM | oct 2024 | 54.658 | 2.517 |
| 2025 | SIM + SIMM (Maule, Ñuble, Aysén) | nov 2025 | 41.604 | 1.681 |
| 2026 | SIMM | oct 2026 | 4.075 | 907 |

### Advertencias que destacamos

- **No incluye Integra.** El universo es JUNJI administración directa, Alternativo y VTF. JUNJI sí usó listas de espera de Integra 2024 para calcular el IBEP, pero no las entregó.
- **No hay lista unificada JUNJI–Integra.** Investigamos la plataforma "Todos al Jardín" (lanzada el 19/10/2026, admisión 2027): unifica JUNJI, SLEP y VTF, pero Integra sigue postulando por integra.cl. **La única excepción es el piloto de Aysén**, donde la plataforma incluye a Integra.
- **2026 no es comparable con 2024–2025.** El SIM acumulaba la espera de todo el año; el SIMM cuenta solo a quienes no obtuvieron vacante en los últimos 3 ciclos. La caída de 54 mil a 4 mil se explica por el cambio de sistema.
- **2025:** Maule, Ñuble y Aysén casi no tienen espera, porque ya estaban en el SIMM.
- **Solo aparecen jardines con espera mayor a 0.** Cada niño se cuenta una vez, en su última postulación. Si después obtuvo matrícula en cualquier jardín JUNJI, no se cuenta.
- **Por verificar:**
  - una guía de prensa de octubre de 2025 decía que en el proceso 2026 solo 7 regiones usaban el SIMM, mientras el oficio dice que lo usaban todas;
  - los jardines que pasaron a depender de un SLEP podrían no estar en la planilla.
- **Patrón territorial estable:** aunque los niveles no se pueden comparar, la correlación de rangos entre 2024 y 2026 es 0,69 entre UV y 0,80 entre comunas. En 2024, cerca del **52% de la espera es de sala cuna**.

---

## Cómo lo usamos

### Desafíos (solo descriptivo)
- **Lista de espera 2024 agregada por UV** como demanda visible (ya está en la base: `esp24_*`). 2026 queda como robustez.
- **Dos usos posibles (por decidir):**
    1. Validar la medida de brecha: en las UV con jardín, ¿más brecha va con más espera?
    2. Calibrar la demanda efectiva: (matrícula + espera) / población 0–3. Es lo mismo que hará el nuevo instrumento de JUNJI.
- **El IBEP como punto de comparación** para la propuesta de criterios de priorización, usando sus debilidades como argumento.
- **Isócronas (≤2,8 km)** como parámetro oficial para un área de influencia que incluya UV vecinas.
- **Recomendación de política:** una puerta de entrada y una lista de espera comunes entre JUNJI e Integra.
- **Contexto (Mineduc, agosto 2026):** 303.646 cupos y 242.360 matriculados (~80% de ocupación), con 61% de asistencia. Hay listas de espera al mismo tiempo que cupos sin usar, lo que muestra un desajuste territorial.

### Tesis (solo contexto institucional; los datos son posteriores a la ventana 2015–2024)
- **No hubo regla formal de apertura antes de 2025.** Las decisiones eran proyecto por proyecto, con herramientas sueltas (factores de ajuste de demanda, buffers). Hubo selección informal según demanda, lo que calza con que las UV tratadas sean más grandes. No permite afirmar que la apertura fue exógena.
- **Las isócronas dan un argumento para los efectos derrame** que pidió el profesor guía el 15/10. Las familias recorren hasta ~2,8 km, así que las UV de control vecinas a una tratada pueden estar expuestas y el efecto se sesgaría hacia cero.
- **Mecanismo de la primera etapa:** la oferta estaba racionada (55 mil niños en espera en 2024, más de la mitad en sala cuna). Por eso abrir un jardín sube la matrícula.
- **La lista de espera no sirve como variable de estimación**, porque es posterior al tratamiento. Además es solo de JUNJI.

---

## Qué falta o se podría volver a pedir

- [ ] **Reclamo ante el Consejo para la Transparencia** por resultados 2024 y 2026 y por debajo de la comuna (plazo: 15 días hábiles desde el 23/10/2026).
- [ ] **Solicitud nueva a JUNJI**, más acotada:
    - el IBEP en Excel con sus variables;
    - la tabla de radios de isócrona por región;
    - los datos de Integra 2024 usados en el IBEP;
    - los **factores de ajuste de demanda antiguos** (Factor PUC y regionales), que son lo más parecido a una regla de apertura en 2015–2024.
- [ ] **Respuesta de Integra** a su propia solicitud de listas de espera (pendiente).
