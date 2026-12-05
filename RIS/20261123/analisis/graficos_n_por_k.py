# Event studies con panel de mujeres tratadas por k (barras) y nota con el grupo de control.
# No toca los gráficos originales, guarda en graficos/n_por_k/ de cada extracción (16/11 y 23/11).
# Barras: personas tratadas distintas en cada k (k = anio - g1). El bin ≤−5 cuenta solo k = −5.
# Control: no tiene k, va en la nota. Si la tabla trae n_entran se cuentan personas distintas; si no, promedio por año.
import os, pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 11})
AZUL = '#2a78d6'

c16 = pd.read_csv('RIS/20261116/coefs_todos_corregido.csv')
d16 = pd.read_csv('RIS/20261116/desc_todos_corregido.csv')
c23 = pd.read_csv('RIS/20261123/coefs_extra.csv')
d23 = pd.read_csv('RIS/20261123/desc_extra_todo.csv')
g16 = 'RIS/20261116/graficos/n_por_k/'
g23 = 'RIS/20261123/graficos/n_por_k/'
os.makedirs(g16, exist_ok=True)
os.makedirs(g23, exist_ok=True)

# Tablas de conteo: columnas anio, g1, n (personas en ese año y cohorte) y, si existe, n_entran
def t16(archivo, bal=None):
    t = d16[(d16.archivo == archivo) & (d16.tabla == 'cohorte_anio')].copy()
    if 'indm' in archivo:
        t['g1'] = t.g1_f
        t['n'] = t.n_mujeres
        if bal == 1:
            t = t[t.bal == 1]
    return t

def t23(archivo, **filtros):
    t = d23[d23.archivo == archivo].copy()
    for col, val in filtros.items():
        t = t[t[col] == val]
    t['n'] = t.n_mujeres
    t['n_entran'] = float('nan')
    return t

def graf(c, archivo, modelo, outcome, esc, ylab, titulo, t, quien, salida, bal=False):
    e = c[(c.archivo == archivo) & (c.modelo == modelo) & (c.outcome == outcome) & (c.k >= -5)].sort_values('k')
    tr = t[t.g1 > 0].copy()
    tr['k'] = tr.anio - tr.g1
    n = tr[(tr.k >= -5) & (tr.k <= 9)].groupby('k').n.sum() / 1000
    ctr = t[t.g1 == 0]
    if bal:
        nc, nt, por = ctr[ctr.anio == 2014].n.sum(), t[t.anio == 2014].n.sum(), ''
    elif ctr.n_entran.notna().any():
        nc, nt, por = ctr.n_entran.sum(), t.n_entran.sum(), ''
    else:
        nc, nt, por = ctr.groupby('anio').n.sum().mean(), t.groupby('anio').n.sum().mean(), ' (promedio por año)'
    f, (a, b) = plt.subplots(2, 1, figsize=(8.5, 6), sharex=True, gridspec_kw={'height_ratios': [3, 1]})
    a.errorbar(e.k, e.b * esc, yerr=1.96 * e.se * esc, fmt='o', color=AZUL, ms=7, mec='white', elinewidth=2)
    a.axhline(0, color='grey', lw=1)
    a.axvline(-0.5, color='grey', lw=0.8, ls='--')
    a.set_ylabel(ylab)
    a.set_title(titulo, fontsize=12, loc='left')
    a.grid(axis='y', color='#e5e5e5'); a.set_axisbelow(True)
    a.spines[['top', 'right']].set_visible(False)
    b.bar(n.index, n.values, color='#bbbbbb', width=0.7)
    for k, v in n.items():
        b.text(k, v + n.max() * 0.03, f'{v:.0f}' if v >= 10 else f'{v:.1f}', ha='center', fontsize=8)
    b.axvline(-0.5, color='grey', lw=0.8, ls='--')
    b.set_ylabel(quien.capitalize() + '\ntratadas (miles)' if quien != 'niños' else 'Niños\ntratados (miles)')
    b.set_ylim(0, n.max() * 1.3)
    b.spines[['top', 'right']].set_visible(False)
    b.set_xticks(range(-5, 10)); b.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
    b.set_xlabel('Años desde la apertura del primer jardín (k)')
    f.tight_layout(rect=(0, 0.04, 1, 1))
    f.text(0.01, 0.012, f'Control{por}: {nc/1000:.0f} mil {quien} de UVs que nunca reciben jardín, {"comparados" if quien == "niños" else "comparadas"} en todos los k. Total: {nt/1000:.0f} mil {quien}.', fontsize=9, color='#555')
    f.savefig(salida + '.png', dpi=150)
    f.savefig(salida + '.pdf')
    plt.close(f)

# ---------- 16/11: modelo principal (sa_w) ----------
graf(c16, 'coefs_lab_corregido', 'sa_w', 'empleo_formal', 100, 'Efecto en empleo formal (pp)', 'Empleo formal de madres (02)', t16('desc_lab_corregido'), 'madres', g16 + 'lab_empleo_n')
graf(c16, 'coefs_lab_corregido', 'sa_w', 'ingreso_real', 1/1000, 'Efecto en ingreso con ceros (miles de $)', 'Ingreso con ceros de madres (02)', t16('desc_lab_corregido'), 'madres', g16 + 'lab_ingreso_real_n')
graf(c16, 'coefs_lab_corregido', 'sa_w', 'meses_todas', 1, 'Efecto en meses con cotización (meses)', 'Meses cotizados de madres (02)', t16('desc_lab_corregido'), 'madres', g16 + 'lab_meses_todas_n')
graf(c16, 'coefs_fert_corregido', 'sa_w', 'tuvo_hijo', 100, 'Efecto en tener un hijo ese año (pp)', 'Fertilidad, tuvo un hijo ese año (01)', t16('desc_fert_corregido'), 'mujeres', g16 + 'fert_tuvo_hijo_n')
graf(c16, 'coefs_fert_corregido', 'sa_w', 'nac_acum', 1, 'Efecto en nacimientos acumulados', 'Fertilidad, nacimientos acumulados (01)', t16('desc_fert_corregido'), 'mujeres', g16 + 'fert_nac_acum_n')
graf(c16, 'coefs_pe_corregido', 'sa_w', 'tasa_matricula', 100, 'Efecto en tasa de matrícula (pp)', 'Primera etapa, matrícula (03)', t16('desc_pe_corregido'), 'niños', g16 + 'pe_matricula_n')

# ---------- 16/11: efecto fijo de mujer (08a), cuentas exactas de su propia tabla ----------
graf(c16, 'coefs_indm_lab_corregido', 'sa_indm', 'empleo_formal', 100, 'Efecto en empleo formal (pp)', 'Empleo, EF de mujer (08a)', t16('desc_indm_lab_corregido'), 'madres', g16 + 'indm_empleo_n')
graf(c16, 'coefs_indm_lab_corregido', 'sa_indm', 'ingreso_real', 1/1000, 'Efecto en ingreso con ceros (miles de $)', 'Ingreso con ceros, EF de mujer (08a)', t16('desc_indm_lab_corregido'), 'madres', g16 + 'indm_ingreso_n')
graf(c16, 'coefs_indm_lab_corregido', 'sa_indm_bal', 'empleo_formal', 100, 'Efecto en empleo formal (pp)', 'Empleo, EF de mujer, balanceada (08a)', t16('desc_indm_lab_corregido', bal=1), 'madres', g16 + 'indm_empleo_bal_n', bal=True)
graf(c16, 'coefs_indm_lab_corregido', 'sa_indm_bal', 'ingreso_real', 1/1000, 'Efecto en ingreso con ceros (miles de $)', 'Ingreso con ceros, EF de mujer, balanceada (08a)', t16('desc_indm_lab_corregido', bal=1), 'madres', g16 + 'indm_ingreso_bal_n', bal=True)

# ---------- 23/11: extras con tabla de conteo propia ----------
graf(c23, 'coefs_todas_extra', 'sa_w_todas', 'empleo_formal', 100, 'Efecto en empleo formal (pp)', 'Empleo, todas las mujeres de 18 a 49 (28)', t23('tend_todas_extra', grupo='todas'), 'mujeres', g23 + 'todas_empleo_n')
graf(c23, 'coefs_todas_extra', 'sa_w_todas', 'ingreso_real', 1/1000, 'Efecto en ingreso con ceros (miles de $)', 'Ingreso con ceros, todas las mujeres de 18 a 49 (28)', t23('tend_todas_extra', grupo='todas'), 'mujeres', g23 + 'todas_ingreso_n')
graf(c23, 'coefs_todas_extra', 'sa_w_todas', 'tuvo_hijo', 100, 'Efecto en tener un hijo ese año (pp)', 'Fertilidad, todas las mujeres de 18 a 49 (28)', t23('tend_todas_extra', grupo='todas'), 'mujeres', g23 + 'todas_fertilidad_n')
graf(c23, 'coefs_todas_extra', 'sa_w_sinh5', 'empleo_formal', 100, 'Efecto en empleo formal (pp)', 'Empleo, placebo sin hijo menor de 5 (28)', t23('tend_todas_extra', grupo='sinh5'), 'mujeres', g23 + 'placebo_empleo_n')
graf(c23, 'coefs_todas_extra', 'sa_w_sinh5', 'ingreso_real', 1/1000, 'Efecto en ingreso con ceros (miles de $)', 'Ingreso con ceros, placebo sin hijo menor de 5 (28)', t23('tend_todas_extra', grupo='sinh5'), 'mujeres', g23 + 'placebo_ingreso_n')
graf(c23, 'coefs_trab14_extra', 'sa_w_tr14', 'empleo_formal', 100, 'Efecto en empleo formal (pp)', 'Empleo, madres que trabajaban en 2014 (29)', t23('desc_trab14_extra', trab14=1), 'madres', g23 + 'trab14_empleo_n')
graf(c23, 'coefs_trab14_extra', 'sa_w_tr14', 'ingreso_real', 1/1000, 'Efecto en ingreso con ceros (miles de $)', 'Ingreso con ceros, madres que trabajaban en 2014 (29)', t23('desc_trab14_extra', trab14=1), 'madres', g23 + 'trab14_ingreso_n')
graf(c23, 'coefs_trab14_extra', 'sa_w_notr14', 'empleo_formal', 100, 'Efecto en empleo formal (pp)', 'Empleo, madres que no trabajaban en 2014 (29)', t23('desc_trab14_extra', trab14=0), 'madres', g23 + 'notr14_empleo_n')
graf(c23, 'coefs_pe_madres_extra', 'sa_w', 'tasa_madres_matric', 100, 'Efecto en % de madres con hijo matriculado (pp)', 'Primera etapa, madres con hijo matriculado (36)', t23('tend_pe_madres_extra'), 'madres', g23 + 'pe_madres_n')
graf(c23, 'coefs_orden_extra', 'sa_w', 'tuvo_2do', 100, 'Efecto en tener el 2° hijo ese año (pp)', 'Fertilidad, tuvo su segundo hijo ese año (30)', t23('tend_orden_extra'), 'mujeres', g23 + 'orden_2do_n')
graf(c23, 'coefs_orden_extra', 'sa_w', 'tuvo_1ro', 100, 'Efecto en tener el 1° hijo ese año (pp)', 'Fertilidad, tuvo su primer hijo ese año (30)', t23('tend_orden_extra'), 'mujeres', g23 + 'orden_1ro_n')
