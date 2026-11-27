# Pendiente RIS, n de mujeres por k en los event studies

Anotado el 27/11/2026. Los gráficos con barras de mujeres tratadas por k están en `RIS/20261116/graficos/n_por_k/` y `RIS/20261123/graficos/n_por_k/` (script `RIS/20261123/analisis/graficos_n_por_k.py`). Algunos no se pudieron hacer, o se hicieron con cuentas que no son las oficiales de la estimación. La próxima vez en RIS hay que sacar el n oficial por año (k) desde la muestra de cada estimación.

## 1. Sin gráfico porque no hay tabla de conteo propia

| Do-file | Modelo | Outcomes |
|---|---|---|
| 28 (todas) | `sa_w_bal_todas` | empleo_formal, ingreso_real, meses_todas, tuvo_hijo |
| 08b (EF mujer fertilidad) | `sa_indm`, `sa_indm_bal` | tuvo_hijo, nac_acum, es_madre |
| 29 (trabajaban 2014) | `sa_indm_tr14` | ingreso_real |
| 29 (trabajaban 2014) | `sa_w_tr14m12` (12 meses en 2014) | ingreso_real |
| vecinos (coefs_vec_extra) | `sa_vec` | tasa_matricula, empleo_formal, ingreso_real |
| suplementos (coefs_sup_extra) | `sa_w_supc`, `sa_w_supg` | tasa_matricula, empleo_formal, ingreso_real, ... |
| 02 y 01 (16/11) | `sa_w_bal` | laborales y fertilidad |
| 02 y 01 (16/11) | `sa_w_chica`, `sa_w_grande` | empleo, ingreso, tuvo_hijo |
| 03 (16/11) | `sa_w_bal`, `sa_w_chica`, `sa_w_grande` | tasa_matricula |
| nivel (coefs_pe_nivel_extra) | `sa_w_salacuna`, `sa_w_jardin` | tasa_matricula |
| orden (coefs_orden_extra) | `sa_w`, `sa_w_1h14` | tuvo_1ro, tuvo_2do, tuvo_3mas, ya_tuvo_2do |

Nota, `tend_orden_extra` y `tend_pe_nivel_extra` sí traen n por año y cohorte. Se pueden graficar sin RIS si la muestra de la tabla es la misma de la estimación (revisar en el do-file antes).

## 2. Con gráfico, pero la nota de control es "promedio por año" (no mujeres distintas)

- 28 todas y placebo (`sa_w_todas`, `sa_w_sinh5`)
- 29 trabajaban y no trabajaban en 2014 (`sa_w_tr14`, `sa_w_notr14`)
- 36 madres con hijo matriculado
- 03 matrícula (16/11), cuenta niños

Las barras de tratadas sí están bien (personas por año y cohorte). Lo que falta es el total de personas distintas de control y en total.

## 3. Qué sacar en RIS (después de cada eventstudyinteract)

Una tabla por estimación con, por k, las personas distintas tratadas, y aparte el total de control distintas. Ejemplo para una estimación:

```stata
gen es = e(sample)
bys rut_inn es: gen tag = (_n == 1)
preserve
keep if es == 1
gen k = anio - g1 if g1 > 0
* tratadas por k (una mujer cuenta una vez por año, o sea una vez por k)
gcollapse (count) n = anio, by(k)
gen modelo = "sa_w_bal_todas"
save "$est/n_k_sa_w_bal_todas.dta", replace
restore
* control distintas
count if es == 1 & g1 == 0 & tag == 1
```

Ojo, en EF mujer la cohorte es `g1_f` y la UV es `uv_fija`. Para k ≤ −5, guardar todos los k (no hacer el bin) para poder elegir después.
