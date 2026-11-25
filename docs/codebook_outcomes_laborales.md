# Codebook — outcomes laborales (madres)

Variables de ingreso y empleo construidas en `02_laboral_v60.do`, `08a_ef_mujer_empleo.do`
y `21_laboral_todas.do` (RIS), a partir de `muestra_laboral_ingresos_v60.dta`.
Montos en pesos nominales anuales salvo que se indique otra cosa. Última revisión: 27/10/2026.

## Variables de origen

| Variable | Fuente | Qué es | Cómo viene |
|---|---|---|---|
| `renta_imponible_anual` | Base de rentas | Sueldo anual imponible (trabajo dependiente). **No incluye** ingreso independiente | Positiva si trabajó; **missing** si no (nunca 0) |
| `monto_dep_anual` | Base de cotizaciones | Ingreso anual dependiente (con contrato), desde cotizaciones | Si la mujer está en la base: dato o 0. Si no está: missing |
| `monto_indep_anual` | Base de cotizaciones | Ingreso anual independiente (boletas de honorarios) | Igual que `monto_dep_anual` |

Chequeo 27/10: entre madres con renta e ingreso independiente > 0, la mediana de
`renta_imponible_anual − monto_dep_anual` es −2 pesos, es decir, la renta es el sueldo
dependiente y no incluye el ingreso independiente.

## Variables construidas

| Variable | En palabras | Construcción |
|---|---|---|
| `ingreso_anual` | Cuánto ganó en el año, **si tiene registro** | Renta + independiente si tiene renta; si no, dependiente + independiente de cotizaciones; missing si no aparece en ninguna |
| `empleo_formal` | Tuvo algún ingreso laboral formal en el año | 1 si `ingreso_anual` > 0 |
| `ingreso_total` | Cuánto ganó, **contando 0 si no trabajó formalmente** | `ingreso_anual` con los missing reemplazados por 0 |
| `ingreso_rel` | Ingreso con ceros como % del promedio del año | 100 × `ingreso_total` / promedio anual de `ingreso_total` (todas las madres de la muestra estimada). 100 = promedio del año |
| `ingreso_mes24` | Ingreso con ceros en **pesos de 2024 al mes** | `ingreso_total` × (promedio 2024 / promedio del año) / 12. Es `ingreso_rel` llevado a pesos; mismo resultado, otra unidad |
| `ln_ingreso` | En qué % cambia el ingreso **de las que sí trabajan** | ln(`ingreso_anual`) solo si > 0 |

## Cómo se interpreta cada una

- **`ingreso_total`, `ingreso_rel` e `ingreso_mes24`** incluyen a todas las madres, trabajen o no.
  Recogen las dos vías a la vez: madres que empiezan a trabajar (pasan de 0 a positivo) y
  madres que ya trabajaban y ganan más. Son el outcome principal de ingreso.
- **`ingreso_mes24`** se lee directo en pesos: un coeficiente de 5.000 significa que el ingreso
  laboral formal promedio de las madres (incluyendo a las que no trabajan) sube $5.000 al mes,
  en pesos de 2024. Es exactamente `ingreso_rel` × (promedio 2024 / 100 / 12), así que la
  significancia y las conclusiones son las mismas que con `ingreso_rel`; solo cambia la unidad.
  Ojo: está llevado a la escala de ingresos de 2024 (promedio de las madres de la muestra), no
  deflactado con IPC.
- **`ln_ingreso`** solo mide a las que trabajan; el coeficiente se lee como % de cambio
  (0,05 ≈ 5%). **Ojo con la composición:** si el jardín hace entrar a trabajar a madres que
  ganan menos que el promedio, el promedio de las que trabajan puede bajar sin que ninguna
  gane menos. Se usa como complemento, no como resultado principal.
- **¿Por qué normalizar por año?** Dividir por el promedio de cada año saca la inflación y el
  crecimiento de los sueldos, así que no hace falta deflactar con IPC.

## Historial de cambios

- **27/10/2026:** se suma `monto_indep_anual` a quienes tienen renta (antes se ignoraba).
  No cambia `empleo_formal`; sube levemente el ingreso de quienes tienen ambas fuentes.
  Se agrega `ingreso_mes24`.
