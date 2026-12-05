# Corte de edad 18–70 en el panel: madres que entran a la muestra al cumplir 18 (05/12/2026)

**Interno. No va a la reunión del 10/12 mientras no esté resuelto.**

## Qué se midió (PASO 0, RIS 05/12)

Muestra laboral de madres (`muestra_laboral_ingresos_v60_entrada.parquet`, `muestra_t1 == 1`). Edad en el año en que cada madre entra a la muestra, solo para entradas después de 2014:

| Edad al entrar | Madres |
|---|---|
| 18 | **60.320** |
| 19 | 7.096 |
| 20 | 7.930 |

Hay unas 53 mil madres de más justo en 18. Son alrededor del 15% de las ~392 mil entradas después de 2014.

## Por qué pasa

- El panel (`rsh_uv_panel_2014_2024.do`, 4 `keep if per_edad >= 18 & per_edad <= 70`) saca a las menores de 18 **cada año**.
- La regla de la muestra de madres (29/10) dice que una mujer es madre si tiene un hijo menor de 5 en **algún** año, y que entra el **primer año en que aparece en los datos**.
- Una mujer que en 2014 tenía, por ejemplo, 15 años y después fue madre (a los 16 o a los 22, da igual) debería entrar en 2014. Con el corte, recién "aparece" al cumplir 18.
- Por eso no son solo madres adolescentes. Son **todas las madres que tenían menos de 18 en algún año del período**, y entran tarde por una regla de la base, no porque lleguen a la UV.

## Qué afecta (por revisar con la corrida sin corte)

- Las entradas a la muestra después de 2014 (tabla 3c de `RIS/PENDIENTE_URGENTE_asignacion_uv_y_entradas.md`, "razón 0").
- La tasa de entrada del 43 (bloque C) también incluye estas entradas. Leerla sabiendo esto.
- La primera etapa (hijos de madres que eran menores de 18) y la clasificación v60 de las más jóvenes.
- Fertilidad (18–35 en 2014) y el placebo del 28 no deberían cambiar, porque cortan por la edad en 2014.

## Qué se está haciendo

- 05/12: se lanzó la cadena sin corte de edad (panel → hijos → 09 → 11 → 03), con respaldo `_18a70` de las bases.
- Lunes 07/12: comparar el N y la primera etapa (`coefs_pe_sinedad`) con la de la tesis. Repetir este `tab` con la base nueva (el pico en 18 debería desaparecer).
- Pendiente decidir: la edad mínima de la muestra laboral, y si se rehacen las estimaciones laborales con la base nueva.

## Pregunta de Mica (05/12): ¿la muestra de madres queda solo con madres "viejas"?

No. Solo faltan los años en que cada madre tenía menos de 18; desde los 18 está igual que todas. El efecto es de **composición en el tiempo**: cada año entran madres jóvenes que antes no se veían (el pico en 18), y en los primeros años faltan las más jóvenes (nivel de empleo algo más alto que el real). Pasa igual en tratadas y control. El balanceado y el EF de mujer excluyen estas entradas y dan un empleo parecido, así que probablemente no mueve el efecto. Confirmar con la corrida sin corte (lunes).
