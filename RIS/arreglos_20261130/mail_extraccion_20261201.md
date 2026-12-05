# Solicitud extraordinaria de extracción RIS, 01/12/2026

**Nombre del estudio.** "Los impactos de la educación parvularia en Chile a través de tres décadas"

**Carpeta exacta desde donde se requiere extraer datos.**
`\\10.60.214.178\Repositorio_Datos_ADM\repositorio_ris\RIS_INVESTIGACION_11\190_impacto_jardines\03_EDITABLES\02_RESULTADOS\Extracción\20261201`

**Archivos exactos que se requiere extraer.**

### A. Resultados agregados

| # | Archivo | Contenido |
|---|---|---|
| 1 | `coefs_trab14_meses.dta` | Coeficientes de estudios de eventos (coeficiente, error estándar, N, n° de unidades vecinales, media del grupo control) por año relativo a la apertura de jardines. Empleo, ingresos y meses trabajados, según si la mujer trabajaba en 2014 |
| 2 | `desc_trab14_meses.dta` | Promedios agregados por unidad vecinal y año de la muestra anterior |
| 3 | `coefs_todas_1835.dta` | Coeficientes de estudios de eventos para todas las mujeres de 18 a 35 años en 2014 y para las que nunca tienen hijos menores de 5 años |
| 4 | `tend_todas_1835.dta` | Promedios por año y cohorte de apertura de la muestra anterior |
| 5 | `V_*.dta` generados por los códigos 7 y 8 | Matrices de varianzas-covarianzas de los coeficientes anteriores |
| 6 | Gráficos (.png/.pdf) generados por los códigos 7 y 8 | Gráficos de los coeficientes |

### B. Códigos

| # | Archivo | Contenido |
|---|---|---|
| 7 | `29_trabajaban2014_meses.do` | Estimación por situación laboral en 2014 |
| 8 | `28_todas_1835.do` | Estimación para todas las mujeres de 18 a 35 años en 2014 y placebo |

**Resguardos aplicados para cumplir con las reglas de extracción.**

- Ningún archivo contiene datos individuales ni identificadores. Todos los resultados están agregados por unidad vecinal, año, grupo o cohorte.
- Los códigos no contienen resultados ni tablas pegadas.

**Explicar brevemente por qué los datos extraídos son necesarios y suficientes para la realización del estudio.**

Se solicitan solo los resultados agregados necesarios para completar la tesis: coeficientes de estudios de eventos, sus matrices de varianzas-covarianzas, promedios agregados y los códigos que los generan. Las matrices de varianzas se necesitan para calcular efectos promedio y pruebas conjuntas fuera del servidor. Se pide como extracción extraordinaria porque el plazo de entrega de la tesis es el 07/12. No se incluyen datos individuales ni identificadores.
