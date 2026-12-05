# Esqueleto tesis: Resultados y Robustez (28/11/2026, robustez actualizada 02/12 tarde)

Orden acordado con Micaella. Cada bloque: qué va, **figuras/tablas**, fuente, mensaje y **dejando fuera**. Números = promedio ponderado k = 0–9.
**Regla de oro (profes):** nunca usar estimaciones que condicionan en algo que el tratamiento cambia (ingreso_trab, meses_trab, "las que trabajan ese año"), ni en el cuerpo, ni en el anexo, ni como referencia. Válido: grupos fijos antes de la apertura (trabajaban en 2014), con ceros.
Regla general: robustez solo con matrícula, empleo e ingreso; meses se menciona una vez ("se comporta como empleo en la balanceada y con EF de mujer").

Rutas de gráficos: `16/` = `RIS/20261116/graficos/`, `23/` = `RIS/20261123/graficos/`, `10/` = `RIS/20261110/graficos/`. Versión con barras de n de tratadas por k en `.../graficos/n_por_k/` (formato preferido para los event study).

---

## RESULTADOS

### Tabla principal
Dos columnas por resultado, **muestra completa | balanceada**, para los 5 resultados (matrícula, empleo, meses, ingreso con ceros, tuvo_hijo). Fuente: 16/11 (`sa_w`, `sa_w_bal`). Ojo: matrícula balanceada tiene artefacto en k = −5 (no afecta el promedio post).
- **Tabla:** `RIS/20261116/tablas/tabla_principal_informe.tex` (ya tiene Panel A completa y Panel B balanceada; la del informe deja fuera la matrícula balanceada, la versión larga `tabla_principal.tex` sí la tiene, con cohortes 2016–2020 y k = −2 a 4).
- **Descriptivas y balance:** `tabla_balance_2014.tex` (va en Datos/Diseño, no aquí).

### 1. Primera etapa
- **Matrícula de los niños de la UV.** +3,0 pp (9,5%), salto inmediato. Fuente 16/11.
- **Madres con hijo matriculado** (+1,4 pp). Fuente 23/11, do-file 36. Mensaje, son las propias madres de la UV las que matriculan.
- **Efecto por nivel (edad del niño).** Niños, sala cuna (menores de 3) +2,6 pp y jardín (3 y 4) +3,7 pp. Madres con hijo en sala cuna +0,8 y en jardín +0,8. Fuente 23/11, do-files 37–38.
- **Párrafo final, superficie de la UV.** La matrícula sube más en UV extensas (+4,2 vs +2,5, dif. p = 0,07); el empleo no se distingue (p = 0,65). Mensaje, el efecto no se diluye en UV grandes. Fuente 23/11, do-file 35.

**Figuras**
- `16/n_por_k/pe_matricula_n.png` (principal)
- `23/n_por_k/pe_madres_n.png` (madres con hijo matriculado)
- `23/pe_ninos_nivel.png` y `23/pe_madres_nivel.png` (por nivel)
- `23/sup_matricula.png` (superficie; o anexo, junto con `23/sup_empleo.png`)
- Anexo: `16/pe_matricula_anexo.png` (balanceada)

**Dejando fuera**
- Exposición según la edad del niño al abrir (do-file 14, `10/expo_01_anios_mat.png`): pierde 34% de los niños.
- Heterogeneidad por población de la UV (`16/het_pob_*.png`): reemplazada por superficie.
- `23/pe_madres_reescalado.png`, `23/empleo_vs_pe_madres.png` (LATE; ver Abierto).
- `23/sup_ingreso.png`, `23/sup_fertilidad.png` (ingreso solo al 10%; fertilidad con pre-tendencias en el límite).

### 2. Empleo
- **Efecto principal + balanceada.** +0,97 pp (1,8%), rampa hasta ~1,6 pp en años 5–9. Balanceada +1,19. Fuente 16/11.

**Figuras**
- `16/n_por_k/lab_empleo_n.png` (principal)
- `16/lab_empleo_ambas.png` (completa vs balanceada; o anexo `16/lab_empleo_anexo.png`)

**Dejando fuera**
- Heterogeneidad por población (`16/het_pob_empleo.png`).

### 3. Meses trabajados
- **Efecto principal + balanceada.** +0,11 meses (2,2%). Fuente 16/11.
- **Una frase de consistencia** (no estimación ni descomposición), el aumento es del tamaño que se esperaría si las madres que empiezan a trabajar lo hacen casi todo el año.

**Figuras**
- `16/n_por_k/lab_meses_todas_n.png`
- Anexo: `16/lab_meses_todas_ambas.png`

### 4. Ingreso laboral
- **Efecto principal + balanceada.** +11,3 mil (3,8%); balanceada +8,7 mil. Fuente 16/11.
- Remitir a robustez (placebo y composición) para la cautela. Razonamiento completo en `RIS/20261123/tema_ingreso.md`.

**Figuras**
- `16/n_por_k/lab_ingreso_real_n.png`
- Anexo: `16/lab_ingreso_real_ambas.png`

**Dejando fuera**
- Descomposición del ingreso y cuenta del sueldo implícito (~1,17 millones): solo para entender/defender, no al texto.
- Heterogeneidad por población (`16/het_pob_ingreso.png`).

### 5. ¿De dónde viene el efecto? Madres que trabajaban y no trabajaban en 2014
- **Diseño.** Solo madres presentes en 2014, grupo fijo según empleo en 2014 (anterior a toda apertura). Mismo modelo que el principal. Fuente 23/11, do-file 29.
- **Empleo.** Ninguno de los dos grupos tiene efecto significativo (trabajaban +0,30, mide no dejar de trabajar; no trabajaban +0,35, mide empezar a trabajar).
- **Ingreso de las que trabajaban.** +7,3 mil (p = 0,046) a nivel UV; con EF de mujer +3,1 mil, no signif. (años 0–4 ≈ iguales). Ingreso de las que no trabajaban: pendiente RIS (#2).
- **Mensaje.** Ningún grupo replica el +0,97; el efecto en empleo podría venir de madres que entran después de 2014 (hipótesis, no medida).
- Ojo regla profes: no decir "más horas" ni "mejores sueldos"; solo "el ingreso con ceros aumenta".

**Figuras**
- `23/trab14_empleo.png` (los dos grupos + todas las madres; versiones con n: `23/n_por_k/trab14_empleo_n.png`, `notr14_empleo_n.png`)
- `23/trab14_ingreso.png` (EF de UV vs EF de mujer; con n: `23/n_por_k/trab14_ingreso_n.png`)

**Dejando fuera**
- Trabajaban los 12 meses de 2014 (`tr14m12`): +5,1 mil n.s., no agrega.
- `23/trab14_niveles.png` (crudo por año): solo si preguntan.

### 6. Fertilidad
- **tuvo_hijo** (principal). Sin efecto (−0,15 pp, n.s.). Fuente 16/11.
- **Orden de nacimiento** (1°, 2°, 3°+, flujos). Sin efecto en ninguno. Fuente 23/11, do-file 30.

**Figuras**
- `16/n_por_k/fert_tuvo_hijo_n.png`
- `23/orden_flujos.png` (o `23/n_por_k/orden_1ro_n.png`, `orden_2do_n.png`)
- Anexo: `16/fert_tuvo_hijo_anexo.png` (balanceada)

**Dejando fuera**
- nac_acum, es_madre (`16/fert_nac_acum*.png`, `ejemplo_nac_acum.png`, `*_nac_acum_vs_suma.png`): no sirven como resultado.
- ya_tuvo_2do (`23/orden_2do_acumulado.png`): salto sin explicar.
- tuvo_hijo según hijos antes de 2014 (h0/h1/h2, `16/fert_tuvo_hijo_por_hijos.png`): reemplazado por orden de nacimiento.
- Fertilidad de todas las mujeres (`23/todas_fertilidad.png`).

### 7. Efectos en UV vecinas (alcance del jardín)
- **Diseño.** Solo UV nunca tratadas; tratada = primer año en que una vecina recibe jardín; control = sin vecina tratada. Fuente 23/11, do-file 31.
- **Matrícula** +0,86 pp (p = 0,005), sin pre-tendencias, ~1/3 del directo. Mensaje, el jardín llega a las vecinas.
- **Empleo** +0,34 (p = 0,12). **Ingreso** no se lee como efecto (pre-tendencias suben de forma continua).
- **Implicancia (cierra la sección).** ~27% de niños y madres del control vive junto a una UV tratada → el efecto principal podría estar **subestimado** (cota gruesa, matrícula ~3,0 → ~3,2; empleo ~0,97 → ~1,06; no estimado, decir como posibilidad).

**Figuras**
- `23/vec_matricula.png`
- `23/vec_empleo.png`
- Anexo: `23/vec_ingreso.png`

**Dejando fuera**
- La cuenta de subestimación como número (es una cota gruesa, decirla como posibilidad).

---

## ROBUSTEZ

**Orden por amenazas (02/12).** Cada sección es una amenaza = una pregunta; cada estimación responde solo una. No va todo, esto es el mapa para elegir.
- TWFE escalonado no va en robustez, se resuelve en la estrategia empírica (por qué SA/CS).
- Contaminación de UV vecinas, decidido 02/12, no va en robustez. Basta con lo que dice Resultados §7 (implicancia de subestimación).

### Amenaza 1. Los barrios tratados venían distintos (tendencias paralelas y no anticipación)
**Estado 02/12.** En el .tex la intro de robustez manda tendencias paralelas al anexo (`Anexo~\ref{...}` vacío). **Por confirmar** si va al anexo o queda como primera subsección.
**Pregunta.** ¿Sin jardín, las UV tratadas habrían seguido igual que las de control? ¿Las mujeres reaccionaron antes de que abriera?
El EF de UV solo saca diferencias fijas; lo que cambia en el tiempo lo cubre el supuesto. Un coeficiente distinto de cero antes de k = 0 puede ser tendencia distinta (sesgo) o anticipación (efecto real que empezó antes); el gráfico no distingue, por eso van juntos pero en párrafos separados.

**1a. Tendencias paralelas**
- **Pre-tendencias** con y sin k ≤ −5 (graficar el bin, reportar ambos p).
- **Cohortes por separado** (tabla), cada cohorte 2015–2018 sube después de su propia apertura, en años calendario distintos.
- **HonestDiD.** Matrícula aguanta 0,75; empleo 0,10; ingreso 0,20. Mensaje, esperable en un efecto chico y gradual; empleo con cautela.
- **Argumento sin estimación, JUNJI no elige el momento según cómo viene el barrio.** Abrir toma años (terreno, licitación, construcción, permisos), difícil calzarlo con un shock del momento.
  - **Fuente propia (Desafíos, transparencia JUNJI, Oficio N° 1823 del 23/10/2026; resumen en `docs/respuesta_transparencia_junji_2026.md`).** JUNJI declara que antes del 22/09/2025 "no disponía de una metodología de focalización territorial"; la actual es solo para inversión en infraestructura y a nivel comunal. Todo nuestro período (aperturas 2015–2024) es antes de eso. Cuidado al escribir, sin regla formal ≠ aleatorio (podría responder a presión local); por eso conviene sumar lo de Manuela y las pre-tendencias. **Integra** (Oficio CI-TR. N°221/2026 del 09/11/2026, solicitud FU001T0001700; resumen en `Trabajo Desafíos/Informe final/punteo_secciones_finales.md`). Evalúa caso a caso, por proyecto (radio de 500 m, brecha comunal, uso de capacidad), sin diagnóstico sistemático del territorio. Ojo, el ejemplo que mandaron usa Censo 2024, o sea describe la práctica actual, no necesariamente la de 2015–2024. Los PDF no están en el repo (el punteo dice guardarlos en `Trabajo Desafíos/solicitud transparencia/`).
  - **Cómo lo hace Manuela (tesis 14/05/26, §3.1.2, `docs/literature/Thesis_Manuela_final_14_05_26.pdf`).** IV con asientos de aperturas JUNJI por comuna-año. Su amenaza principal es que la oferta se expanda donde hay shocks de demanda laboral o exceso de demanda por cuidado. Responde con (i) el argumento institucional de los rezagos de implementación (cita Eberhard, Berthelon, Kruger y Lauer 2020) y (ii) un test, la utilización rezagada (matrícula/capacidad en t−1, t−2, t−3) no predice aperturas (p conjunto 0,46) pero sí expansiones chicas y cierres (Tabla 2). Concluye que las aperturas son shocks discretos de inversión, no respuesta a demanda reciente. Para nosotros, el párrafo institucional sirve tal cual; el test (demanda previa → momento de apertura entre UV algún día tratadas) queda para el paper.

**1b. No anticipación**
- Para usar el jardín hay que matricular; antes de abrir no hay vacante, no hay a qué reaccionar en empleo.
- Pre-tendencias planas son consistentes con no anticipación (mismos gráficos que 1a, no figura nueva).

**Figuras/tablas**
- Pre-tendencias: en los gráficos principales (no hace falta figura nueva).
- `RIS/20261116/tablas/tabla_cohortes_empleo.tex`
- Anexo: `16/honestdid_empleo_con_bin.png`

**Dejando fuera**
- `16/honestdid_explicacion.png` (didáctico, para presentación).
- Descomposición de k ≤ −5 por cohorte (cohorte 2022, `analisis/bin_k5_por_cohorte.py`): solo si preguntan; queda en `temas_para_profes.md`.

### Amenaza 2. Otro shock en el barrio que coincide con la apertura (placebo)
**Estado 02/12.** No escrita. En el .tex va **antes** de Composición (la intro ya la anuncia como primera amenaza).
**Pregunta.** ¿El efecto viene del cuidado o de algo del barrio que llega en k = 0? (Ni el EF ni las pre-tendencias lo ven.)
**Actualizado 02/12 con la extracción del 01/12. Los detalles se piensan cuando lleguemos a escribirla.**

- **Idea central.** Si algo del barrio (no el cuidado) explicara el efecto, debería aparecer también en mujeres que no usan el jardín. Se muestran **los dos placebos** (decidido 01/12, no elegir por resultado).
  - Placebo amplio (23/11, mujeres 18–49 cada año sin hijo menor de 5). Empleo +0,19, n.s.
  - Placebo joven (01/12, mujeres 18–35 en 2014 sin hijo menor de 5, misma muestra que fertilidad). Empleo +0,85 (0,49), p ≈ 0,08; balanceado +0,88 (0,54), p ≈ 0,10. Sigue a las madres k por k, solo menos preciso.
  - Mensaje provisional. El empleo de las madres sube sin pre-tendencias y es significativo; no se puede descartar que parte opere por canales además del cuidado.
  - Paper (idea de Manuela, Tabla 9 Panel B), madres con hijos fuera de la edad del jardín.
- **Ingreso.** Sube en los dos placebos y en el joven desde antes de la apertura (completa −15,4 / −9,5 / −5,3 / −3,9 mil en k ≤ −5 a −2). **Pendiente, lectura de Mica.**
- **Notas de lo conversado (para tener a la vista al escribir, no son texto).**
  - El placebo joven ya no respalda "el efecto es solo de las madres"; tampoco dice que el efecto en madres sea falso.
  - Hipótesis empleo (no medidas). (a) El jardín contrata mujeres jóvenes del barrio (≈ media mujer por UV, compatible con un jardín de 10–20 trabajadoras). (b) Mujeres sin hijos que cuidan niños del hogar. (c) Algo del barrio.
  - Hipótesis ingreso (`RIS/20261123/tema_ingreso.md`). Entradas al registro, abuelas (idea de Mica, Carneiro; calza más con el placebo amplio, el joven tiene 18–35 en 2014), definición de la muestra por edad, algo del barrio. Las llegadas no cambian → no son mudanzas.
  - Todas las mujeres (+1,1 pp) ya no va en robustez; si sirve, se menciona aquí junto al placebo joven. Conecta con composición (ingreso con EF de mujer ≈ 0, dilución).
  - Pendiente, decidir si se le comenta a Andrés antes del viernes 04/12.

**Figuras**
- `23/placebo_empleo.png`, `23/placebo_ingreso.png` (amplio)
- `RIS/20261201/graficos/placebo_empleo.png`, `placebo_ingreso.png` (joven, completa y balanceado)

### Amenaza 3. Cambió quién vive en el barrio (composición)
**Estado 02/12. ESCRITA** en el .tex (subsección "Composición de las UV"). Contenido final:
- Dos formas de cambio (mudanzas, entradas al RSH); fecundidad en una frase con remisión a §Fertilidad y `fig:ninos`.
- Mudanzas, 8,3% vs 7,9% al año; llegadas/salidas con definiciones en el texto, `fig:mudanzas` en anexo (`madres_mudanzas.png`), nota al pie desde 2017 / hasta k = 6.
- Balanceada (remite a tabla principal) y EF de mujer, empleo 0,51 y 0,66 balanceada, "sin pre-tendencias en los cuatro años previos" + nota al pie del bin k ≤ −5 positivo y significativo. Meses, una frase (signif. solo al 10% en balanceada).
- Ingreso, no se mantiene con EF de mujer (dilución como compatibilidad, no prueba); cautela.
- Cierre, "el aumento del empleo no se explica solo por cambios en quiénes viven en la UV, ya que las mismas madres trabajan más".
- Figura `fig:fijo` = `entregas/entrega_AFG/ef_mujer_panel.png` (4 paneles, empleo e ingreso × completa y balanceada, con k ≤ −5; script `code/build/16_fig_ef_mujer_robustez.py`). Reemplaza `indm_4_resultados_v2.png`.

**Pregunta.** ¿Cambian las mismas mujeres o cambia la población de la UV?
- Abrir remitiendo a la balanceada de la tabla principal (sin entradas, empleo igual o mayor).
- **EF de mujer** (UV fija). Empleo +0,51 (p = 0,056), balanceada +0,66**. Ingreso +1,3 mil (IC −3 a +6), compatible con cero y con el aumento esperado si unas pocas madres empiezan a trabajar (dilución). Atenuación, >40% fuera de UV fija desde k = 5. Fuente 16/11.
- **Llegadas y salidas** (madres, cohortes 2018–2024). Sin cambio. Fuente 23/11, 32 A.
- **Conclusión acordada 02/12.** Pregunta, ¿el efecto viene de que las mismas madres cambian o de que cambian las madres de la UV?
  1. El jardín no atrae madres (llegadas y salidas sin cambio).
  2. Las UV tratadas crecen ~2% al año desde antes de la apertura, sin quiebre en k = 0, así que el crecimiento no lo causa el jardín. Inscripción en el RSH inducida por el jardín (JUNJI usa el RSH) no se mide directo, pero si fuera grande se vería como aceleración en el n° de mujeres, y no se ve.
  3. Empleo, no es composición (balanceada y EF de mujer lo mantienen).
  4. Ingreso, no se puede descartar (sin pre-tendencia en la principal, pero EF de mujer ≈ 0).
  - Frase posible para cerrar, "el número de mujeres de las UV tratadas crece antes y después de la apertura, sin quiebre al abrir el jardín".
  - Aparte, que el barrio cambie por algo paralelo al jardín es tendencias paralelas, no composición. No se ve en la principal (ingreso p = 0,99), solo en otras muestras (todas, placebo, vecinas).
  - Versión 01/12 (28, muestra 18–35 en 2014) idéntica a la `_fert` del 23/11. Gráfico `RIS/20261201/graficos/todas_mov_panel.png`. Detalle en `RIS/20261201/resumen_resultados.md`.
  - Paper, contar mujeres que aparecen por primera vez en el RSH por UV-año y estimar con el mismo modelo.

**Figuras/tablas**
- `RIS/20261116/tablas/tabla_ef_mujer.tex`
- `16/comp_uv_indm_empleo.png` y `16/comp_uv_indm_ingreso.png` (nivel UV vs EF de mujer; con n: `16/n_por_k/indm_empleo_n.png`, `indm_ingreso_n.png`, y balanceadas `indm_*_bal_n.png`)
- `23/madres_mudanzas.png`
- Anexo: `23/entradas_por_k.png` (crudo)
- Anexo: `16/lab_n_hijos_menor5.png` (n° de hijos menores de 5 no cambia; apoya que la muestra no cambia por fertilidad)

**Dejando fuera**
- Número de mujeres (`23/todas_n_mujeres.png`), decidido 02/12. Lo cubren mejor llegadas/salidas, balanceada y EF de mujer; además crece desde antes (parece pre-tendencia), no cuadra fácil con las tasas de llegada y es de todas las mujeres, no madres. Si preguntan, "las tratadas venían creciendo desde antes y la apertura no cambia esa tendencia".
- `16/mudanzas_sa_mov.png`: mal normalizado (cohortes 2015–17).
- `23/todas_mudanzas.png`: reemplazado por la de madres.
- `16/indm_4_resultados*.png`, `comp_uv_indm_es_madre.png`, `comp_uv_indm_tuvo_hijo.png`.
- Tabla cruda de entradas por año calendario y por cohorte.

### Amenaza 4. El resultado depende del grupo de control
**Pregunta.** ¿Se mantiene si hubiéramos elegido distinto el grupo de control?
**Estado 02/12.** Por escribir. Solo grupo de control (la muestra de todas las mujeres se sacó, ver Dejando fuera).

1. **Sumar al control las UV con jardín en 2014** (~2.400 UV). Empleo **+0,83 pp** promedio ponderado k = 0–9 con el criterio de la Tabla 1 (pesos `cohorte_anio` de 16/11, que reproducen el 0,97 de la principal); ≈ 14% menor, misma forma. **Sin ee ni p por ahora**: la V existe en el RIS (`$est/V_sa_w_stock_empleo_formal`, guardada por el 23) pero no se extrajo; pedirla en la próxima extracción; en el texto, "cerca de 15% menor" o 0,83 sin error estándar. El "−16%" del resumen 10/11 es con promedios simples (1,12 → 0,94). El "+0,8" de la presentación 26/11 no tiene cálculo documentado. Fuente coefs `RIS/20261110/coefs_ctrl_stock.csv` (misma base que 16/11). Matrícula no se corrió.
   - **Conteo 02/12** (base de jardines del repo, `data/build/junji_uv.csv` + `integra_uv.csv`, reproduce 2.394 UV con jardín en 2014 y 319 tratadas): **394 de 2.394 (16%) abren otro jardín 2015–2024** (384 con año corregido por paneles). No descuenta cierres.
   - Dos lecturas no separables (10/11): control parcialmente tratado (esas 394) o tendencia de empleo distinta en UV con jardín en 2014. En el texto, las dos como posibilidad.
   - Paper, estimar con UV de 2014 en el control **sin** esas 394 → separa las dos lecturas.
2. **CS con control todavía no tratadas** (solo las 319 UV que algún día reciben jardín, sin nunca tratadas). Matrícula +3,4; empleo +1,7 (rampa más empinada; previos lejanos, k = −6 a −4, negativos); ingreso +10,2 (p = 0,12). Fuente 23/11, 32 B.
3. **Cierre.** Con distintos controles el efecto en empleo mantiene signo y forma; el tamaño se mueve entre 0,83 y 1,7 pp (o "entre cerca de 15% menor y bastante mayor que la principal").

**Figuras**
- `23/cs_matricula.png`, `23/cs_empleo.png` (anexo: `23/cs_ingreso.png`, `23/cs_fertilidad.png`)
- `slides/figs_20261126/B2a_empleo_stock.png` (o anexo `10/stock_01_empleo.png`, `10/stock_02_ingreso.png`)

**Dejando fuera**
- **Todas las mujeres 18–35 en 2014** (completa y balanceada; figura `entregas/entrega_AFG/todas_vs_madres_empleo.png`, script `code/build/17_fig_todas_vs_madres.py`), decidido 02/12. Mismo N de UV-año que madres (46.590 vs 46.427, casi las mismas UV) y muestras traslapadas (madres de 18–35 en 2014 están en ambas), así que el parecido es en parte mecánico y no responde nada nuevo. La parte informativa (mujeres sin hijos pequeños) ya es el placebo joven (amenaza 2). Números por si preguntan, completa sigue a madres k por k hasta k = 7; balanceada +1,1 pp (0,33).
- Todas las mujeres 18–49 cada año (`23/todas_empleo.png`, `todas_ingreso.png`, `10/todas_*.png`, `16/todas_mujeres_empleo*.png`): problema de entradas/salidas por edad.
- CS con control nunca tratadas (`10/cs_*.png`): casi idéntico a SA, no agrega.

---

## Abierto
- LATE (~0,58), ¿discusión o fuera? (`23/empleo_vs_pe_madres.png`, `pe_madres_reescalado.png`)
- Pendientes RIS en `RIS/PENDIENTE_cosas_chicas_RIS.md`.
