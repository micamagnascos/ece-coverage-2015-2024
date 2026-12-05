# Cosas chicas para el RIS (si alcanza, antes de la tesis) — 28/11/2026

Detalle y para qué sirve cada una: `RIS/20261123/tema_ingreso.md`, sección 5.

| # | Qué | Do-file base | Costo | Prueba |
|---|---|---|---|---|
| 1 | Placebo (nunca hijo menor de 5) **balanceado, cohorte fija por edad en 2014**, separado por tramo (18–34 / 40–49): empleo e ingreso | 28 | Rápido (nivel UV) | Definición por edad, entradas, abuelas |
| 2 | **Ingreso con ceros de las que NO trabajaban en 2014** | 29, bloque C | Muy rápido (4 líneas, ver abajo) | Dilución |
| 2b | **Meses (con ceros) en los grupos del 29** (trabajaban / no trabajaban 2014) | 29 | Rápido: agregar `meses_todas` a los 3 `gcollapse (mean)` + 2 regresiones | ¿Las que ya trabajaban trabajan más meses? |
| 3 | Placebo con **EF de mujer** (UV fija) | 28 + lógica del 08a | Lento | Barrio vs composición |
| 4 | (Opcional) Primera etapa con **UV con jardín en 2014 como control** | 03 + lógica del 23 B | Rápido | Grupo de control en matrícula |

## Código para el #2 (va después del empleo del bloque C del 29, antes del EF de mujer)

Correr solo hasta el final del bloque C. **Cambiar el nombre del postfile** (`coefs_trab14_extra.dta` se reemplaza).

```stata
* CAMBIO 1: ingreso con ceros de las que NO trabajaban en 2014
quietly sum ingreso_real if nunca_tratada == 1 & grupo == "notr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "notr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_notr14 ingreso_real `m0w'
guardarV notr14_ingreso_real
```

Esperado: ~+1,5 mil (empleo +0,35 pp × sueldo de entrada ~450 mil); probablemente no significativo.

## Código para el #2b (meses con ceros por grupo, en el mismo 29; correr junto con el #2)

**(a) En los 3 colapsos** (líneas ~89, ~96 y ~103), agregar `meses_todas` dentro de `(mean)`:

```stata
* CAMBIO 2: agregar meses_todas al colapso (repetir en los 3 grupos)
gcollapse (mean) empleo_formal ingreso_real meses_todas per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
```

**(b) Regresiones** (después del #2, antes del EF de mujer):

```stata
* CAMBIO 3: meses con ceros, trabajaban en 2014
quietly sum meses_todas if nunca_tratada == 1 & grupo == "tr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 if grupo == "tr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_tr14 meses_todas `m0w'
guardarV tr14_meses_todas

* CAMBIO 4: meses con ceros, NO trabajaban en 2014
quietly sum meses_todas if nunca_tratada == 1 & grupo == "notr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 if grupo == "notr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_notr14 meses_todas `m0w'
guardarV notr14_meses_todas
```

Para qué: si el +7,3 mil de ingreso de las que trabajaban viene de más meses, se ve aquí. Meses con ceros = no condiciona en trabajar (permitido por la regla de los profes).
