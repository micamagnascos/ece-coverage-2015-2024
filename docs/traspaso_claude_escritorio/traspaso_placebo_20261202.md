# Traspaso, placebo (robustez §3), extracciones 23/11 y 01/12/2026

Para escribir la sección de robustez §3 de la tesis ("otro shock en el barrio que coincida con la apertura"). Revisado en conjunto con Mica el 01/12 y el 02/12. **La sección todavía no está escrita y falta pensarla. Aquí van la idea central y lo conversado, no un texto cerrado.**

## Idea central

Si algo del barrio, y no el acceso al cuidado, explicara el efecto, debería aparecer también en mujeres que no usan el jardín. Se estima el mismo modelo en mujeres que **nunca tienen un hijo menor de 5** en el período (placebo). Se muestran **los dos placebos** (decisión 01/12). La muestra correcta es la joven, y mostrar solo el amplio sería elegir por resultado. El amplio no está mal hecho, responde otra pregunta.

## Los dos placebos

| | Placebo amplio (23/11) | Placebo joven (01/12) |
|---|---|---|
| Muestra | Mujeres v60 de 18 a 49 cada año, sin hijo menor de 5 (entran y salen por edad) | Mujeres v60 de 18 a 35 en 2014, sin hijo menor de 5 (misma muestra que fertilidad, do-file 01) |
| Do-file | 28 (23/11) | `28_todas_1835.do` (01/12) |
| Media control empleo | — | 62,6% (balanceado 58,5%) |
| Empleo, promedio k = 0–9 | +0,19 pp (0,29), n.s. | **+0,85 pp (0,49), p ≈ 0,08**; balanceado +0,88 (0,54), p ≈ 0,10 |
| Ingreso con ceros | ≈ +7 mil, significativo | Sube desde antes de la apertura (ver abajo) |

Modelo igual al principal. Sun y Abraham a nivel UV-año, ponderado por número de mujeres, EF de UV y año, errores agrupados por UV, control UV nunca tratadas. Promedios ponderados por observaciones tratadas en cada k, con los pesos del 23/11 (no se extrajeron los del 01/12).

### Empleo, placebo joven
- Sigue a las madres k por k (madres +0,97 pp), solo es menos preciso. No es significativo.
- Lectura de Mica, "no es significativo, pero el de la muestra anterior era mucho menos; hay un mini efecto y debería ser cero".

### Ingreso, placebo joven
- Completa, k ≤ −5 a −2, −15,4 / −9,5 / −5,3 / −3,9 mil; después +8,2 mil (k = 3), +32,9 mil (k = 6). Sube parejo desde antes.
- Balanceado, pre −20,3 / −6,0 / −2,2 / −3,6 mil; después +9,3 mil (k = 3), +16,5 mil (k = 6), n.s.
- **Pendiente, la lectura de Mica.**

## Lo conversado (para tener en cuenta, no es texto)

- El placebo joven **ya no respalda** que el efecto en empleo sea solo de las madres, así que deja de ser evidencia a favor del canal del cuidado. **No dice** que el efecto en madres sea falso. Mensaje que se mantiene, el empleo formal de las madres sube, sin pre-tendencias y significativo. El ingreso sigue con cautela.
- Texto base propuesto el 01/12 (por trabajar).
  > "En el placebo amplio (todas las mujeres de 18 a 49 sin hijos pequeños) el empleo no cambia. En las mujeres jóvenes sin hijos pequeños sube algo, aunque no de forma significativa. Una explicación posible es que el jardín contrata trabajadoras, en su mayoría mujeres jóvenes del barrio. Por eso no se puede descartar que parte del efecto sobre el empleo opere por canales además del cuidado."
- Hipótesis del empleo (no medidas). (a) El jardín contrata mujeres (educadoras, técnicas, auxiliares, con empleo formal). Cuenta gruesa, ≈ 33 mujeres placebo por UV; +1,4 pp ≈ media mujer por UV, compatible con un jardín de 10 a 20 trabajadoras. (b) Mujeres sin hijos que cuidan niños del hogar. (c) Algo del barrio.
- Hipótesis del ingreso (detalle en `RIS/20261123/tema_ingreso.md`). Entradas al registro, abuelas (idea de Mica, a partir de Carneiro; calza más con el placebo amplio, porque el joven tiene 18 a 35 en 2014), definición de la muestra por edad, algo del barrio. Las llegadas no cambian, así que no son mudanzas. No se pueden separar con estos datos y van en próximos pasos.
- Conexiones. Robustez §5, todas las mujeres de 18 a 35 balanceada, empleo +1,1 pp (0,33), ya no es "la mitad" de las madres, por lo que no sirve el argumento "se diluye al sumar mujeres sin hijos, entonces opera por el cuidado". Composición, el ingreso con EF de mujer ≈ 0 (+1,3 mil), compatible con dilución.
- Reglas. No decidir qué placebo mostrar según el resultado. No usar resultados que condicionan en trabajar. Hipótesis como hipótesis.
- Pendiente, decidir si se le comenta a Andrés antes del viernes 04/12.

## Figuras

- Amplio, `RIS/20261123/graficos/placebo_empleo.png`, `placebo_ingreso.png` (con n, `RIS/20261123/graficos/n_por_k/placebo_*_n.png`).
- Joven, `RIS/20261201/graficos/placebo_empleo.png`, `placebo_ingreso.png` (azul completa, naranjo balanceado).
