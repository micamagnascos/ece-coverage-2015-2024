# Solicitud de extracción RIS — 16/11/2026

**Nombre del estudio:** "Los impactos de la educación parvularia en Chile a través de tres décadas"

**Carpeta exacta desde donde se requiere extraer datos:**
`\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\02_RESULTADOS\Extracción\20261116`

**Archivos exactos que se requiere extraer (11 archivos, 27 elementos):**

### A. Resultados agregados

| # | Archivo | Dimensión | Contenido |
|---|---|---|---|
| 1 | `coefs_todos_corregido.csv` | 968 x 9 | Coeficientes de estudios de eventos (coeficiente, error estándar, N, n° de unidades vecinales, media del grupo control) por año relativo a la apertura de jardines. Incluye matrícula parvularia, empleo, ingresos, meses trabajados, fertilidad y cambios de unidad vecinal, estimados a nivel de unidad vecinal y año, y con efecto fijo individual |
| 2 | `V_todos_corregido.csv` | 902 x 16 | Matrices de varianzas-covarianzas de los coeficientes anteriores (65 modelos; la columna "nombre" identifica el modelo) |
| 3 | `desc_todos_corregido.csv` | 3027 x 60 | Estadísticas descriptivas agregadas por año, grupo (tratado/control), cohorte de apertura y edad; tendencias por año y cohorte; tabla de balance 2014 |
| 4 | `tablas.txt` | 17 tablas | Tablas de frecuencia y resumen copiadas de los registros de estimación (tamaño de las unidades vecinales, distribución de las muestras, controles de construcción de variables) |

### B. Códigos

| # | Archivo | Contenido |
|---|---|---|
| 5 | `02_laboral_corregido.do` | Estimación de resultados laborales |
| 6 | `03_primera_etapa_corregido.do` | Estimación de la primera etapa (matrícula parvularia) |
| 7 | `01_fertilidad_corregido.do` | Estimación de fertilidad |
| 8 | `25_descriptivas_corregido.do` | Estadísticas descriptivas de las muestras |
| 9 | `08a_ef_mujer_empleo_corregido.do` | Estimación con efecto fijo individual, resultados laborales |
| 10 | `08b_ef_mujer_fert_corregido.do` | Estimación con efecto fijo individual, fertilidad |
| 11 | `26_juntar_extraccion_corregido.do` | Unión de los resultados en los archivos 1 a 3 |

**Resguardos aplicados para cumplir con las reglas de extracción:**

- Ningún archivo contiene datos individuales ni identificadores. Todos los resultados son agregados por unidad vecinal, año, grupo o cohorte.
- **Mínimo de 10 casos por celda.** En `desc_todos_corregido.csv`, toda celda que resume a menos de 10 personas quedó como valor faltante: los conteos de personas (`n`), de nacimientos (`n_nac`), de matriculados (`n_mat`) y de mujeres que ingresan a la muestra (`n_entran`). También quedaron como faltantes las tasas asociadas (`tuvo_hijo`, `tasa_mat`) cuando su conteo es menor que 10, para que el conteo no pueda recuperarse multiplicando la tasa por el número de personas.
- En la tabla de matrícula por año y edad (`por_anio_edad`) se eliminaron las filas de edades 5 a 9 (87 filas), que corresponden a niños repetidos en el panel y no pertenecen a la población de estudio (0 a 4 años).
- En `tablas.txt`, las celdas con menos de 10 personas se reemplazaron por "<10". Las tablas que cuentan unidades vecinales corresponden a unidades territoriales.
- Los códigos no contienen resultados ni tablas pegadas.

**Explicar brevemente por qué los datos extraídos son necesarios y suficientes para la realización del estudio:**

Se solicitan solo los resultados agregados necesarios para la tesis: coeficientes de estudios de eventos, sus matrices de varianzas-covarianzas, tablas descriptivas agregadas y los códigos que los generan. Las matrices de varianzas se necesitan para calcular efectos promedio, pruebas conjuntas y análisis de sensibilidad de los supuestos de identificación fuera del servidor. Las descriptivas permiten caracterizar las muestras y expresar los efectos en porcentaje. Los códigos documentan las estimaciones para verificar y replicar los resultados. No se incluyen datos individuales ni identificadores.
