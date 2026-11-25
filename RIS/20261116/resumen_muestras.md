# Resumen de muestras (extracción 16/11)

Fuente: `RIS/20261116/resumen_resultados.md` (secciones 1, 2.1, 2.6, 2.7 y 2.8). Todas: v60, solo UV sin jardín en 2014. C = control, T = tratadas.

## 1. Personas en cada muestra

| Muestra | Quiénes | Personas distintas | Balanceadas (11 años) | 2014 | 2024 |
|---|---|---|---|---|---|
| Madres (laboral) | Mujeres con algún hijo < 5 en 2014–2024, 18–70 años | 816.836 (C 698.991 / T 117.845) | 246.961 (30%; C 213.067 / T 33.894) | 424.580 (C 365.426 / T 59.154) | 593.993 (C 508.052 / T 85.941) |
| Mujeres (fecundidad) | Mujeres de 18–35 años en 2014, con o sin hijos | 1.022.069 (C 876.981 / T 145.088) | 301.834 (29,5%; C 261.181 / T 40.653) | 562.271 (C 484.979 / T 77.292) | 735.925 (C 631.742 / T 104.183) |
| Niños (primera etapa) | Niños de 0–4 años, hijos de madres v60 | no extraído (el `25` no tiene `gunique run_alu_inn`) | no aplica | 290.978 (C 249.974 / T 41.004) | 224.859 (C 192.766 / T 32.093) |
| EF de mujer, laboral | Madres con UV fija en la muestra; tratadas solo si entran antes de la apertura | 584.721 (C 515.474 / T 69.247) | 357.063 (C 307.131 / T 49.932) | 424.580 (C 365.426 / T 59.154) | — |
| EF de mujer, fecundidad | Igual, con la muestra de fecundidad | 754.518 (C 668.112 / T 86.406) | 431.345 (C 372.017 / T 59.328) | — | — |

- **C/T en "personas distintas" y "balanceadas":** cada mujer se cuenta una vez, en el grupo de la UV de su **primer año en la muestra** (`25_descriptivas_corregido.do`, l. 61 y 96: `keep if entra == 1`). Si después se muda a una UV del otro grupo, no cambia de columna. En EF de mujer, el grupo es el de su UV fija. En las columnas 2014 y 2024, el grupo es el de la UV de ese año.
- Las muestras de mujeres crecen en el tiempo porque cada una entra el primer año que aparece en el RSH y nadie sale.
- La de niños baja (−23%) porque cada año son los niños de 0–4 que hay (caída de la natalidad).

## 2. Observaciones en las regresiones

| Muestra | Unidad | N completa | UV | N balanceada | UV |
|---|---|---|---|---|---|
| Primera etapa (matrícula) | UV-año | 45.788 | 4.422 | 43.939 | 4.325 |
| Laboral (madres) | UV-año | 46.427 | 4.448 | 45.425 | 4.326 |
| Fecundidad (18–35) | UV-año | 46.590 | 4.460 | 45.702 | 4.341 |
| EF de mujer, laboral | Mujer-año | 5.609.254 | 4.275 | 3.927.693 | 4.097 |
| EF de mujer, fecundidad | Mujer-año | 6.947.019 | 4.297 | 4.744.795 | 4.116 |

## 3. Ojo: "balanceada" no significa lo mismo en todas

| Muestra | Qué es la balanceada |
|---|---|
| Laboral y fecundidad (nivel UV) | Mujeres observadas los 11 años en UV de la muestra |
| EF de mujer | Mujeres que entran en 2014 y se observan los 11 años en cualquier UV (por eso hay más: 357 mil vs 247 mil) |
| Primera etapa (niños) | Panel balanceado en tiempo de evento: solo cohortes 2016–2020, cada una de k = −2 a 4 (las nunca tratadas, todas). No balancea niños |
