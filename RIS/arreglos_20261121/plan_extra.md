# Estimaciones extra: última corrida RIS antes de la tesis (preparado 21/11/2026)

Los do-files se piden para **incorporar al RIS** (no se tipean). Son todos nuevos, con el sufijo `_extra`, y no pisan nada del 16/11.
Usan las bases UV-año que ya guardaron el `02`, `03` y `01` corregidos. Antes de correr, confirmar que siguen en `$muestra`:
`lab_corregido_uv.dta`, `fert_corregido_uv.dta`, `salidas_lab_uv_corregido.dta`, `salidas_fert_uv_corregido.dta`.

| Do-file | Pregunta | Muestra | Resultados | Tiempo |
|---|---|---|---|---|
| `28` todas las mujeres | ¿El efecto es solo en las madres o en todas las mujeres? (tipo Carneiro) | Todas las v60 de 18 a 49 cada año. Placebo: las que **nunca** tienen hijo menor de 5 | empleo, ingreso con ceros, meses (todas); empleo e ingreso (placebo) | Lento (merges) |
| `29` trabajaban en 2014 | ¿Cambia el ingreso de las madres que ya trabajaban antes de la apertura? | EF de mujer, UV fija, solo madres observadas en 2014 | Trabajaban en 2014: ingreso con ceros y empleo. Trabajaban los 12 meses: ingreso. No trabajaban: empleo | Horas (sesión 2) |
| `30` segundo hijo | ¿En qué orden de nacimiento está el (no) efecto en fertilidad? | Igual que el `01` (18 a 35 en 2014) | 1 si ese año tiene su 1.er / 2.º / 3.er o más hijo (suman `tuvo_hijo`) | Medio |
| `31` vecinas | ¿Sube la matrícula en las UV sin jardín cuando abre uno en una UV pegada? | Solo UV nunca tratadas. Tratamiento = primer año en que abre un jardín en una vecina | matrícula; empleo e ingreso de las madres | Rápido |
| `32` robustez | (A) Llegadas y salidas bien normalizadas. (B) ¿Se mantiene comparando solo UV que reciben jardín? | (A) sin cohortes 2015–2017. (B) control = cohortes 2022–2024, años 2014–2021 | (A) llegadas y salidas, laboral y fertilidad. (B) matrícula, empleo, ingreso | Rápido |
| `33` descriptivas | Lo que faltó anotar el 16/11 | — | meses en tendencias, % nacimientos 18–35, población RSH 2014/2024, duplicados de niños (log) | Medio |
| `34` juntar | Junta todo en 3 archivos | — | `coefs_extra`, `V_extra`, `desc_extra_todo` | Rápido |

## Cuidados de cada uno

- **`28`:** misma especificación que el `02` (ponderado, controla edad promedio). La muestra sale de la base de fertilidad del `09` (v60, 18–49 cada año), que ya trae la edad, así que no hace falta el merge extra del `21`. El placebo es una buena prueba del mecanismo: si el efecto también aparece en mujeres que no pueden usar el jardín, sería otra cosa (por ejemplo, empleo en el barrio).
- **`29`:** "trabajaba en 2014" es una característica **anterior** a toda apertura, así que no rompe la regla de oro. El resultado es el ingreso **con ceros** (no se vuelve a condicionar en trabajar en t). Para la cohorte 2015, 2014 es su k = −1: el grupo se define en el año de referencia. Las que trabajaban en 2014 bajan un poco su empleo después (reversión a la media), pero eso les pasa igual a tratadas y control y lo absorben los EF de año. **Confirmar con Jorge antes de usar el resultado.**
- **`30`:** el orden se calcula con la **base de hijos** (`hijos_filtrado_2014_2024`), no con `hijos_total`. `hijos_total` solo suma los nacimientos de los años en que la mujer está en el RSH, y para las que entran tarde el orden saldría mal. El resultado es un **flujo** sobre todas las mujeres (como `tuvo_hijo`), así que no tiene el problema de los acumulados. **No requiere más trabajo de la base.**
- **`31`:** necesita subir `pares_vecinas_uv.dta` (lista UV–UV pegada; solo geografía, sale del shapefile público de UV 2024; lo genera `code/build/10_pares_vecinas_uv.py`). El año de apertura de cada vecina se calcula **dentro del RIS** con la base de cobertura (primer año en que `n_total` supera el stock de 2014), así que calza con el tratamiento de la base. Localmente: de 4.174 UV nunca tratadas, 1.664 tienen una vecina que abre (315 en 2015, 344 en 2016, 381 en 2017…) y 2.510 no tienen ninguna (son el control).
- **`32` A:** sin 2015–2017, cada cohorte tiene su k = −1 y los coeficientes vuelven a estar relativos a k = −1. Solo llega hasta k = 6.
- **`32` B:** el control son pocas UV (2022: 11, 2023: 8, 2024: 4), así que los intervalos van a ser anchos. Solo sirve como chequeo de dirección y tamaño. Llega hasta k = 6.
