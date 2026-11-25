# PENDIENTE URGENTE (después de las vacaciones): asignación de UV, 2022 y entradas a la muestra

Reúne todo lo conversado entre el 30/10 y el 24/11. **El problema no está bien diagnosticado todavía.** En la tesis casi no se toca: solo se describe, sin atribuir causas.

**Explicación completa (24/11), con esquemas, definiciones y lo óptimo para pedir al RIS: `RIS/asignacion_uv_2022/asignacion_uv_explicacion.pdf`.** Micaella confirma que 2022–2024 está bien asignado: el chequeo B ya no es prioridad.

Documentos con el detalle:
- `RIS/arreglos_20261030/diagnostico_crosswalk_20261030.md`: diagnóstico y arreglo del crosswalk (30/10), verificación (02/11), salto de 2022 y chequeos propuestos.
- `RIS/20261116/resumen_resultados.md`: secciones 2.1 (entradas), "Nota para pensar: picos de entrada en 2020 y 2022", mudanzas (bloque 6) y EF de mujer (4.5).
- `RIS/20261123/temas_para_profes.md`: secciones 2 (k ≤ −5 y cohorte 2022), 3 (número de mujeres), 4 (muestra "todas") y 5 (entradas a la muestra laboral).

---

## 1. Cómo se asigna la UV a cada mujer

```
2022–2024:  Mujer → [carto] → código RSH del año → [shapes: polígono con mayor área] → UV 2024
2016–2021:  Mujer → [carto] → código RSH del año → [votación: dónde vive su gente el año siguiente] → UV 2024
2014–2015:  toman la UV de 2016
```
- Antes de 2022, los códigos del carto y de las shapes no coinciden, así que la votación reemplaza al cruce con shapes.
- **2022 cambia la cartografía de las UV.** La "mudanza" de 2022 compara dos métodos distintos: la UV de 2021 por votación contra la UV de 2022 por shapes.

## 2. Lo que ya se arregló (30/10)

La votación sacaba del diccionario los códigos ambiguo/division (línea 68 del crosswalk), y eso generaba ~15 pp de mudanzas falsas al año entre 2016 y 2021. **Arreglado.** Después del arreglo, `mueve24` queda en 4–9% todos los años, **salvo 2022 = 23–27%**.

## 3. Lo que sigue sin resolver

### 3a. El salto de 2022
- `mueve24` en 2022: ~27% en la muestra laboral (tratadas 27,0%, control 26,4%), contra ~7% en un año normal. Exceso: ~16–20 pp, unas ~500 mil mujeres en la base completa.
- 30% de las mujeres cambia de **código RSH** en 2022, contra <10% en otros años: hay un quiebre en el carto mismo.
- Entre las que "se mudan" en 2022, solo el 4% mantiene su código.
- ~20% de los códigos de 2021 (ambiguo + division) cubren un área que en 2024 son dos o más UV. A toda la gente del código se le asigna una sola UV, así que la parte "perdedora" queda mal asignada en 2016–2021.
- **Las shapes de 2022–2024 no están validadas.** El 5% de mudanzas en 2023–24 no las valida, porque mismo código ⇒ misma UV por construcción.

### 3b. UV y madres que aparecen o desaparecen en 2022 (muestra de estimación)
- UV con madres en la muestra: control +203 (3.904 → 4.107) y tratadas +12 (306 → 318) en 2022, contra 0–30 en otros años.
- **Cohorte 2022:** 10 UV hasta 2021 y 11 desde 2022; madres 6.482 (2021) → 5.797 (2022). Es la única cohorte que pierde madres. **Abre justo en 2022.**
- **Cohorte 2023:** madres 2.612 (2021) → 3.646 (2022). Su k = −1 **es** 2022.

### 3c. Entradas a la muestra laboral (regla del 29/10: entra el primer año en que aparece en los datos)
816.836 madres; **52% en 2014 y 48% entran después** (392.256).

| Año | 2015 | 2016 | 2017 | 2018 | 2019 | 2020 | 2021 | 2022 | 2023 | 2024 |
|---|---|---|---|---|---|---|---|---|---|---|
| Madres que entran | 34.965 | 22.679 | 42.338 | 37.989 | 36.121 | 56.472 | 48.815 | **77.013** | 18.097 | 17.767 |
| % de la muestra | 7,7 | 4,7 | 8,5 | 7,4 | 6,9 | 10,5 | 8,8 | **13,1** | 3,1 | 3,0 |
| Fertilidad (edad fija 18–35 en 2014) | 26.478 | 16.619 | 40.124 | 37.175 | 37.531 | 79.414 | 79.425 | **101.845** | 20.836 | 20.351 |
| `mueve24` laboral (%) | — | — | 6,9 | 6,8 | 6,9 | 11,9 | 10,3 | **26,9** | 6,3 | 6,6 |

Razones posibles de entrada (**no medidas por separado**):
1. Se inscribe en el RSH después (pico de 2020–2021 con el IFE; también pasa en fertilidad, con edad fija).
2. Se cambia de una UV excluida (con jardín en 2014) a una de la muestra.
3. 2022: reasignación de UV por la cartografía. Debería haber también salidas; el neto positivo sugiere que entran más de las que salen, y **no sabemos por qué**.

Pistas:
- En 2023–2024, los años "limpios", entran solo ~18 mil por año. En 2015–2019, 23–42 mil (votación + paso de FPS a RSH en 2016).
- **57% de las madres está los 11 años en el panel completo (todas las UV), pero solo 30% en la muestra de estimación** → los años en UV excluidas pesan mucho (razones 2–3).

### 3d. Lo que se ve en las estimaciones
- **Punto agrupado k ≤ −5 (empleo):** ~46–50% de su peso es la **cohorte 2022**. Datos crudos: madres +1,6 pp → +0,6 sin 2022; todas +2,1 → +0,5; placebo +2,6 → +0,4. **No pasa en matrícula ni fertilidad.** En el efecto post, la cohorte 2022 pesa solo 3,1%.
- **No calza del todo con "es solo 2022":** en la cohorte 2022, la brecha de empleo con el control baja gradualmente desde 2014 (5,7 → 1,6 en 2021), antes del cambio de cartografía.
- **Número de mujeres en las UV tratadas** (`ln_n_mujeres`): crece respecto del control de forma continua desde antes de la apertura (≤−5: −15%; k = 3–6: +6–7%). Las tasas de llegada y salida no cambian con la apertura (cohortes 2018+). Origen desconocido.
- **Placebo de ingreso** (+7,4 mil) y **EF de mujer** (ingreso +1,3 mil, no significativo): una de las hipótesis es composición (cambios en quiénes viven en la UV). No demostrado.
- Brecha cruda de empleo tratadas − control: 2019 0,34; 2020 0,87; 2021 1,16; 2022 1,44; 2023 1,62; 2024 1,56 pp. Sube desde 2020, no solo en 2022.

### 3d-bis. ¿Más entradas a la muestra después de la apertura? (señal CRUDA, 24/11, bloque 4; no estimada)
% de mujeres que entra a la muestra ese año, tratadas − control, por k (crudo, `cohorte_anio` del 16/11, sin controles ni ee):
- Fertilidad: k = −5 a −1 entre −0,31 y +0,22; **k = 0: +0,70 · 1: +0,65 · 2: +1,35 · 3: +0,70** · 4: −0,39 · 5: +1,39 · 6: +0,26.
- Laboral: k = −5 a −1 entre −0,36 y +0,24; **k = 0: +0,50 · 1: +0,63 · 2: +1,06 · 3: +1,01** · 4: −0,27 · 5: +1,65 · 6: +0,64.
- Antes de abrir, ~0; después, algo más en tratadas. **Pero lo estimado dice que la apertura no cambia el número de mujeres (ya venía creciendo, ~2% al año antes y después) ni las mudanzas**, y la tabla cruda no cuadra del todo con eso (antes de abrir las entradas son iguales y el número igual crece más en tratadas). Solo es algo a revisar con una estimación de verdad; si existiera, serían inscripciones nuevas en el RSH. Hipótesis.
- Podría explicar (no demostrado) el salto en k = 0 de `ya_tuvo_2do` (acumulado) con pre-tendencias limpias y sin salto en nacimientos, y el crecimiento de `ln_n_mujeres` hasta k ≈ 3. Puede afectar a **todos** los resultados medidos como promedio de la UV. Las versiones balanceadas y con EF de mujer no tienen esas entradas.
- Para medir: tasa de entrada como resultado del estudio de eventos (UV-año), y entradas por razón (sección 4, punto 3).

### 3e. Por qué puede importar
- **Atenuación:** mujeres de UV no tratadas contadas como tratadas y al revés → empuja el efecto hacia cero.
- **Puede no ser aleatorio:** las tratadas son ~2 veces más grandes y pueden dividirse más. 2022 cae en un k distinto según la cohorte (k = 0 en la cohorte 2022, k = −1 en la 2023, k = 5 en la 2017): puede deformar la dinámica y las pre-tendencias.
- **UV fija (EF de mujer):** usa la primera UV (antes de 2022): no hay salto, pero una mujer mal asignada queda mal todos los años.

---

## 4. Qué hacer (en orden sugerido; nada escrito ni corrido)

1. **Chequeo B (puente carto–shapes 2022–2024):** ¿coinciden comuna y nombre para cada código? ¿Cuánta gente queda en códigos sin shape? Si no coinciden, 2022–2024 tampoco está limpio. Partir por este.
2. **Chequeo A (solo carto):** para cada código de 2021, % de su gente que queda en su código 2022 más común (comparar con 2020 → 2021).
3. **Entradas por razón:** en el panel completo (antes de `keep if muestra_t1 == 1`), para cada madre en su primer año en la muestra: ¿estaba en los datos el año anterior? No → aparece en los datos (razón 1); sí, en una UV excluida → razón 2 o 3 (si es 2022, probablemente 3). Contar entradas y salidas de 2022 entre UV excluidas y de la muestra.
4. **`mudanzas_2022.do`** (`arreglos_20261014`) y `cambia_uv24_s22` (ya está en la base): mudanzas sin 2022.
5. **Robusteces:** estimar sin las cohortes 2022 (y 2023); sin las mujeres de códigos 2021 ambiguo/division; UV fija anclada en 2022 (ojo: asigna mal a quienes se mudaron de verdad antes).
6. Asignar la UV con información de cada mujer (su UV en 2022) en vez de por código.

## 5. En la tesis

- Describir sin atribuir causas. Por ejemplo: *"En 2022 cambia la cartografía de las unidades vecinales, lo que genera cambios de UV que en buena parte no corresponden a mudanzas; el aumento es parecido en tratadas y control."*
- Sobre k ≤ −5: *"...cerca de la mitad de su peso corresponde a una cohorte de 10 UV que abre en 2022, año en que cambia la cartografía. Revisar esta cohorte queda como trabajo futuro."*
- Qué hacer con k ≤ −5 en los gráficos: **sin decidir** (Micaella).
