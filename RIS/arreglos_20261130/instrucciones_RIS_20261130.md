# RIS lunes 30/11: cambios a mano en el 29 y el 28

Orden:
1. **29** (rápido, todo a nivel de UV). Es lo más importante.
2. **28 placebo por edad** (lento por los merges con rentas y cotizaciones), si alcanzas. Se puede dejar corriendo.

Regla: no tocar los do-files originales. **Guardar una copia con nombre nuevo** y editar la copia. Así no se reemplazan los .dta del 23/11.
Cada cambio lleva su línea `* CAMBIO N:` ARRIBA.

Los números de línea son los del do-file original (`arreglos_20261121`). Si borras algo, las líneas de más abajo se corren. Por eso conviene **ir de abajo hacia arriba**, o buscar el texto con Ctrl+F.

---

## 1. Do-file 29 → guardar como `29_trabajaban2014_meses.do`

Agrega dos cosas.
- Ingreso con ceros de las que NO trabajaban en 2014 (#2).
- Meses con ceros, para las que trabajaban y para las que no (#2b).

También se borra la parte lenta (EF de mujer), que ya está en la extracción del 23/11.

**De abajo hacia arriba:**

### (a) Líneas 183–190 (final). Reemplazar por
```stata
* CAMBIO 7: nuevo postfile y graficos nuevos
use "$est/coefs_trab14_meses.dta", clear
list modelo outcome N n_uv media_ctr if k == -1

grafico coefs_trab14_meses ingreso_real sa_w_notr14
grafico coefs_trab14_meses meses_todas sa_w_tr14
grafico coefs_trab14_meses meses_todas sa_w_notr14
```

### (b) Líneas 146–178. BORRAR
Es todo el bloque `*2. ROBUSTEZ: EF DE MUJER` (desde el título hasta `guardarV indm_tr14_ingreso_real`). **No borrar** `postclose pf` (línea 180).
Arriba de donde estaba, dejar:
```stata
* CAMBIO 6: se saca el EF de mujer (ya esta en la extraccion del 23/11)
```

### (c) Después de la línea 143 (`guardarV notr14_empleo_formal`). Pegar
```stata
* CAMBIO 3: ingreso con ceros de las que NO trabajaban en 2014
quietly sum ingreso_real if nunca_tratada == 1 & grupo == "notr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "notr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_notr14 ingreso_real `m0w'
guardarV notr14_ingreso_real

* CAMBIO 4: meses con ceros, trabajaban en 2014
quietly sum meses_todas if nunca_tratada == 1 & grupo == "tr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 if grupo == "tr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_tr14 meses_todas `m0w'
guardarV tr14_meses_todas

* CAMBIO 5: meses con ceros, NO trabajaban en 2014
quietly sum meses_todas if nunca_tratada == 1 & grupo == "notr14" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract meses_todas d1-d4 d6-d15 if grupo == "notr14" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) covariates(per_edad) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_notr14 meses_todas `m0w'
guardarV notr14_meses_todas
```

### (d) Líneas 89, 96 y 103 (los 3 `gcollapse`). Agregar `meses_todas`
En los tres, agregar `meses_todas` después de `ingreso_real`. Así queda cada uno:
```stata
* CAMBIO 2: se agrega meses_todas
gcollapse (mean) empleo_formal ingreso_real meses_todas per_edad (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
```
(La línea `* CAMBIO 2` va arriba de cada uno de los tres.)

### (e) Nombres de archivos (líneas 15, 69 y 84)
```stata
* CAMBIO 1: nombres nuevos para no reemplazar los del 23/11
log using "$est/log_trab14_meses.txt", text replace
```
```stata
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_trab14_meses.dta", replace
```
```stata
save "$est/desc_trab14_meses.dta", replace
```

**Revisar en el log.**
- `tab grupo anio`: los 3 grupos en los 11 años.
- La lista final: 7 modelos con `k == -1` (los 4 antiguos más los 3 nuevos), con n_uv cerca de 4.400.

---

## 2. Do-file 28 → guardar como `28_placebo_edad.do` (si alcanzas)

**Pregunta.** ¿El ingreso del placebo (+7 mil) sube porque entran mujeres nuevas, o porque son las mayores (las abuelas)?

**Cómo.** Placebo (nunca tienen hijo menor de 5) con **cohorte fija**, es decir, mujeres que ya están en 2014, separadas por la edad que tenían en 2014.
- **18–34 en 2014, balanceada** (los 11 años). Siempre tienen menos de 50, así que se pueden seguir completas.
- **40–49 en 2014.** No se puede balancear, porque salen al cumplir 50. Igual es cohorte fija, así que nadie entra después de 2014.

Sin `per_edad`. En una cohorte fija, la edad promedio sube 1 por año, así que la absorbe el EF de año (igual que en la balanceada del 02).

**Se mantiene igual del original:** las líneas 1–94 (carga, merges y outcomes), salvo los cambios de abajo. **Se borra** casi todo lo demás.

**De abajo hacia arriba:**

### (a) Líneas 96–290. BORRAR TODO y pegar esto
Se deja solo el `log close` del final (línea 292).

```stata
* CAMBIO 3: placebo por edad en 2014 (cohorte fija). 18-34 balanceada, 40-49
keep if alguna_h5 == 0 & !missing(edad14)

preserve
keep if edad14 <= 34 & n_anios_t1 == 11
gunique rut_inn
gcollapse (mean) empleo_formal ingreso_real (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
gen grupo = "p1834"
tempfile p1834
save `p1834'
restore

keep if edad14 >= 40
gunique rut_inn
gcollapse (mean) empleo_formal ingreso_real (sum) n_mujeres = uno (firstnm) g1 rel_t1, by(id_uv_2024 anio)
gen grupo = "p4049"
append using `p1834'
* REVISAR: los 2 grupos en los 11 años
tab grupo anio

gen nunca_tratada = (g1 == 0)
gen rel_t1_bin = rel_t1
replace rel_t1_bin = -5 if rel_t1 < -5
replace rel_t1_bin = -1 if missing(rel_t1)
* REVISAR: 15 valores de -5 a 9
tab rel_t1_bin
tab rel_t1_bin, gen(d)

capture postclose pf
postfile pf str20 modelo str20 outcome k b se N n_uv media_ctr using "$est/coefs_placebo_edad.dta", replace

quietly sum empleo_formal if nunca_tratada == 1 & grupo == "p1834" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grupo == "p1834" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_p1834 empleo_formal `m0w'
guardarV p1834_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 & grupo == "p1834" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "p1834" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_p1834 ingreso_real `m0w'
guardarV p1834_ingreso_real

quietly sum empleo_formal if nunca_tratada == 1 & grupo == "p4049" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract empleo_formal d1-d4 d6-d15 if grupo == "p4049" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_p4049 empleo_formal `m0w'
guardarV p4049_empleo_formal

quietly sum ingreso_real if nunca_tratada == 1 & grupo == "p4049" [aw= n_mujeres]
local m0w = r(mean)
eventstudyinteract ingreso_real d1-d4 d6-d15 if grupo == "p4049" [aw= n_mujeres], cohort(g1) control_cohort(nunca_tratada) absorb(id_uv_2024 anio) vce(cluster id_uv_2024)
guardar sa_w_p4049 ingreso_real `m0w'
guardarV p4049_ingreso_real

postclose pf

use "$est/coefs_placebo_edad.dta", clear
list modelo outcome N n_uv media_ctr if k == -1
grafico coefs_placebo_edad ingreso_real sa_w_p1834
grafico coefs_placebo_edad ingreso_real sa_w_p4049
```

### (b) Después de la línea 49 (`drop tag_m hijo5`). Pegar
```stata
* CAMBIO 2: edad en 2014 (cohorte fija). Missing = no esta en 2014
gen e14 = per_edad if anio == 2014
bys rut_inn: egen edad14 = max(e14)
drop e14
* REVISAR Y ANOTAR: mujeres placebo en cada tramo
bys rut_inn: gen tag_m = (_n == 1)
count if tag_m == 1 & alguna_h5 == 0 & edad14 <= 34 & n_anios_t1 == 11
count if tag_m == 1 & alguna_h5 == 0 & edad14 >= 40 & !missing(edad14)
drop tag_m
```

### (c) Líneas 18–30 (`CAMBIO 2: TASA DE SALIDA`, desde `sort` hasta `drop uv_ant ...`). BORRAR
Así no se reemplaza `salidas_todas_extra_uv.dta`. Arriba dejar:
```stata
* CAMBIO 1: se saca la tasa de salida (no se usa aqui)
```
Y en la línea 10:
```stata
log using "$est/log_placebo_edad.txt", text replace
```

**Revisar en el log.**
- Los dos `count` (cuántas mujeres placebo hay en cada tramo).
- `tab grupo anio`.
- Lista final: 4 modelos, con n_uv cerca de 4.450.

---

## 3. Anotar a mano (si no se pide extracción)

Al final de cada do-file, antes de `log close`, agregar una lista corta.

**En el 29:**
```stata
* CAMBIO 8: lista corta para anotar a mano
list modelo outcome k b se media_ctr N n_uv if inlist(k, -3, -2, 0, 3, 6) & (outcome == "meses_todas" | (modelo == "sa_w_notr14" & outcome == "ingreso_real")), noobs sep(5)
```
**En el 28:**
```stata
* CAMBIO 4: lista corta para anotar a mano
list modelo outcome k b se media_ctr N n_uv if inlist(k, -3, -2, 0, 3, 6), noobs sep(5)
```

Por modelo se anotan 5 filas (k = −3, −2, 0, 3 y 6), con b y se, más la media del control, N y n_uv.
- El 29 tiene 3 modelos nuevos, así que son 15 filas.
- El 28 tiene 4 modelos, así que son 20 filas.

Con k = −3 y −2 se ve la pre-tendencia, y con k = 0, 3 y 6 el efecto.

---

## 4. Extracción

Pedir:
- `coefs_trab14_meses.dta` y `desc_trab14_meses.dta`
- `log_trab14_meses.txt`
- los gráficos del 29
- si corrió el 28: `coefs_placebo_edad.dta`, `log_placebo_edad.txt` y sus gráficos

Al llegar, correr `revisar_extraccion.py`.
