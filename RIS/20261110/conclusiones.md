# Conclusiones: extracción 10/11/2026

## Robustez: grupo de control y estimador (23)

- El resultado no depende de cómo se definieron las tratadas y las excluidas. Si se suman como control las ~2.400 UV que ya tenían jardín en 2014 (6.545 UV de control en vez de ~4.130; las mismas 319 tratadas), el patrón y la significancia se mantienen.
- El efecto es algo menor (−16% en empleo, −18% en ingreso con ceros): el empleo de las madres sube ≈ 0,9 pp en promedio después de la apertura, en vez de 1,1 pp.
- Dos lecturas posibles de por qué baja, sin forma de separarlas con lo extraído:
  1. Las UV de stock tienen una tendencia de empleo algo más alta.
  2. Algunas UV de stock que abrieron otro jardín después de 2014 quedan como control, lo que lleva el efecto hacia 0.
  En cualquier caso, esta versión funciona como límite inferior razonable.
- Los pre cercanos (k = −4 a −2) siguen en 0. El pre lejano de ingreso (k ≤ −5) sube a 5,7 y pasa a ser significativo. Es el mismo grupo de años lejanos de siempre, no algo nuevo.
- Con Callaway-Sant'Anna (mismo control) el resultado es prácticamente igual año por año. El resultado se sostiene con otro estimador y con otro grupo de control.
- Los EE casi no cambian al sumar controles, y es lo esperable:
  - Lo que entra son más UV de control, no más mujeres por UV. La regresión es a nivel UV-año, con cluster por UV.
  - Simplificando, la varianza es ≈ variación de las tratadas / 319 + variación de los controles / n.º de controles. La primera parte no cambia (son las mismas 319 UV). La segunda ya era chica con ~4.130 controles, así que pasar a 6.545 casi no la mueve.
  - Además, las UV de stock son más heterogéneas, lo que agrega algo de ruido.
  - Los EE sí bajan cuando hay más mujeres dentro de cada UV, porque el promedio de cada UV-año es menos ruidoso. Es lo que pasa en el 21: en empleo, k = −2 baja de 0,0021 a 0,0015.

## Todas las mujeres v60 (21)

**Qué mujeres hay en cada muestra.** Las dos parten de la base RSH/FPS (`rsh_uv_panel_2014_2024.do`), que solo tiene mujeres de 18 a 70 años. Las dos son v60 (vulnerables según su primer año con información: puntaje FPS ≤ 13.500 en 2014–15, o calificación ≤ 60% desde 2016) y viven en UV sin jardín en 2014 (`muestra_t1 == 1`).

| | Principal ("madres", 09 + 02) | Todas las mujeres (21) |
|---|---|---|
| Condición de hijos | Tuvo un hijo menor de 5 en **algún** año 2014–2024 | Ninguna |
| Años que entran | **Todos** sus años en el RSH, también antes de que nazca el hijo y después de que cumpla 5 (`keep if anio >= anio_hijo` está comentado) | Solo los años en que tiene 18–49 |
| Edad | 18 a 70 | 18 a 49 |

- "Todas" contiene a casi todas las madres de la principal (en sus años de 18 a 49) más las mujeres que nunca tuvieron un hijo menor de 5 en el período. Quienes cambian son las mujeres dentro de cada UV; las UV son casi las mismas (4.468 vs 4.448).

**Resultados**
- El efecto en empleo baja a la mitad: ≈ 0,6 pp en promedio post, contra 1,1 pp en las madres. Tiene la misma forma, gradual y creciente, y entre k = 1 y 4 deja de ser significativo. Calza con que el efecto viene casi todo de las madres: el jardín cambia el trabajo de quienes tienen hijos pequeños.
- El ingreso con ceros no se puede comparar entre las dos muestras: `ingreso_rel` es el % del promedio de cada muestra, y los promedios son distintos. Se podrá comparar con todo en pesos de 2024.
- En empleo, k ≤ −5 sale significativo en "todas" (1,3 pp, IC 0,4–2,2), con las madres no. Son los mismos años lejanos de las cohortes tardías; con EE más chicos ahora sí aparece.

## Exposición según la edad del niño (14)

**No responde lo que se buscaba.** La pregunta era si el salto de matrícula al abrir el jardín es mayor en alguna edad. El 14 suma todos los años matriculado entre los 0 y 4 en un solo número (un niño por fila, EF de UV y de año de nacimiento), así que no separa por edad. La pregunta queda para el futuro con `RIS/arreglos_20261104/27_primera_etapa_edad_corregido.do` (primera etapa por edad, SA).

Lo poco que sí dice:
- Más exposición da más años de matrícula en total (+0,13 años si nació con el jardín abierto, +0,12 con 1–2 años, +0,04 con 3–4), pero por año expuesto el efecto es parecido, ≈ 3 pp: igual a la primera etapa por UV.
- La edad 0 (sala cuna) casi no aporta: el grupo 1 y el grupo 2 dan casi lo mismo.
- Se pierde el 34% de los niños por no aparecer todos los años esperados, así que la muestra son familias más estables.
