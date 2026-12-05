# Para preparar la reunión del jueves 10/12/2026

Reunión de avances del paper (un día antes de la defensa de la tesis). Meta: una hora con cosas para mostrar. Resume lo decidido y lo corrido entre el 03/12 y el 05/12. **Los resultados nuevos todavía no están extraídos.** Se revisan cuando llegue la extracción (pedirla el lunes 07/12), bloque por bloque.

## Estructura propuesta (una hora)

1. **Recordatorio, explicado bien (~15 min).** En la reunión anterior Mica sintió que no lo pudo explicar bien.
   - Resultados principales: primera etapa, empleo, ingreso, fertilidad.
   - **Empleo escalado por la primera etapa:** ≈ 1,9 pp (k = 0 a 4) y ≈ 5,2 pp (k = 5 a 9) por cada 10 pp de matrícula, en el rango de la literatura. Detalle en `docs/escalado_empleo_por_matricula.md`. Es una razón de dos coeficientes, no un IV, así que se presenta como orden de magnitud.
   - Trabajaban y no trabajaban en 2014 (29): ingreso y meses trabajados.
   - EF de mujer: el empleo se mantiene y el ingreso no.
   - Orden de nacimiento: primer hijo, segundo y tercero o más, todos ≈ 0 y sin pre-tendencias. Gráfico `RIS/20261123/graficos/n_por_k/orden_flujos_n.png` (lo que pidió Andrés).
2. **Placebos (~15 min).** Mica todavía no los sabe explicar. Hay que prepararlos antes. Ver la sección de abajo.
3. **Resultados nuevos (~20 min).** Los de la tabla, según lo que salga en la extracción.
4. **Hoja de ruta (~10 min).** Mecanismos (cambios de empleador, tratamiento n → n+1, decisiones a nivel de jardín), la edad del hijo (39) y la asignación de UV.

## Lo corrido en el RIS el 05/12

| Do-file | Qué responde | Estado | Archivo de coeficientes |
|---|---|---|---|
| 41 `41_pe_sin_vecinas.do` | Primera etapa, empleo e ingreso **sacando del control** las UV pegadas a una tratada (pedido del advisor: que las vecinas no contaminen el control) | Corrió | `coefs_sin_vecinas` |
| 43 `43_entradas.do` | ¿Entran más madres nuevas a la UV cuando abre el jardín? (tasa de entrada como resultado; sin la cohorte 2015) | Corrió. Mica dice que **no es significativo**. En 2022 entra el 13% | `coefs_entradas` |
| 40 `40_placebo_edad.do` | Placebo separado por edad en 2014: 18–25 vs. 26–35 | Corrió. Lectura de Mica: empleo "sale bien"; ingreso sube desde k = 4, **sin pre-tendencias**. Faltan los números | `coefs_placebo_edad` |
| 24 `24_ef_mujer_uv2022.do` | EF de mujer con la UV fija **desde 2022** (bien asignada, sin votación). Prueba de la mala asignación de 2016–2021 | Corriendo (base vieja) | `coefs_indm_uv22` |
| Cadena sin corte de edad | Panel sin el `keep` de 18–70 → hijos → 09 → 11 → `03_primera_etapa_sinedad` | Corriendo | `coefs_pe_sinedad` |

Todos guardan además el n por k (`n_k_*.dta`) para los gráficos con barras.

**Falta para el lunes 07/12:**
- 42 (placebo con EF de mujer)
- 39 (empleo e ingreso según la edad del hijo menor: sala cuna, jardín o sin hijo menor de 5)
- Robustez sin las mujeres en códigos 2021 ambiguos o divididos (segunda prueba de la mala asignación)

El 42 y el 39 deben leer las copias `_18a70` del parquet, porque desde el 05/12 las bases son las nuevas, sin corte de edad.

## Placebos, qué hay que poder explicar (preparar antes del jueves)

Base: `docs/traspaso_claude_escritorio/traspaso_placebo_20261202.md`. Paso 1 visto el 04/12. Faltan los pasos 2 a 5.

1. **La idea.** Si el empleo sube por el cuidado, a las mujeres que no usan el jardín no debería pasarles nada.
2. **Por qué hay dos placebos.** El amplio (23/11) son mujeres de 18 a 49 **cada año**, que entran y salen por edad. Da empleo ≈ 0. El joven (01/12) son mujeres de 18 a 35 **en 2014**, la muestra de fertilidad. Su empleo sube casi igual que el de las madres (+0,85 pp, p ≈ 0,08).
3. **Ingreso.** En el placebo joven sube desde antes de la apertura.
4. **Hipótesis, no medidas:**
   - el jardín contrata mujeres jóvenes del barrio
   - mujeres sin hijos que cuidan niños de su hogar
   - algo del barrio
5. **Pruebas nuevas:**
   - **40, por edad.** Ver si el placebo se concentra en las jóvenes, lo que calzaría con la contratación.
   - **42, EF de mujer.** Ver si son las mismas mujeres o un cambio en quiénes viven en la UV.
   - **39, grupo "sin hijo menor de 5".** Placebo dentro de las madres.

Decisión del 01/12: se muestran **los dos** placebos. No se elige uno según el resultado.

## NO va a la reunión (interno)

- **Corte de edad de 18 en el panel.** 60.320 madres entran a la muestra justo a los 18, contra ~7 mil a los 19 o a los 20 (≈ 15% de las entradas después de 2014). Es un error de construcción de la base. No se menciona mientras no esté resuelto. Detalle en `corte_18_entradas_20261205.md`. Si la primera etapa sin corte sale parecida, más adelante se puede contar como "se rehízo la base sin restricción de edad y el resultado se mantiene".
- La tasa de entrada del 43 incluye estas entradas a los 18. Si se muestra, decir solo que la apertura no cambia la entrada de madres nuevas.
- Mala asignación de UV antes de 2022: si sale el tema, presentarlo como trabajo en curso (24 + sin códigos ambiguos). No como un error.

## Descartado (para no volver a proponerlo)

- `tuvo_2mas` (segundo o más): Andrés quiere primero, segundo y tercero o más **por separado**, y eso ya existe.
- Estimar sin la cohorte 2022: prueba débil. Solo mide la coincidencia de abrir en 2022, no la mala asignación.
- 27 (primera etapa por edad del niño): ya está cubierto por el 37 (sala cuna vs. jardín).
- Lo que ya estaba hecho: CS (≈ UVs alguna vez tratadas), primera etapa en vecinas, control = UV con jardín en 2014, llegadas y salidas sin las cohortes 2015–2017.

## Formato (reglas de siempre)

- Láminas: solo resultados ponderados, una conclusión (⇒) en cada lámina de resultados, pocos números y magnitudes en palabras simples.
- Gráficos con barras de n por k y la nota del control.
- No usar resultados que condicionan en trabajar.
- Las hipótesis se presentan como hipótesis.
- Nada de "provisional" ni de confesar errores frente a los profesores.
