# Bloque 2: madres (02, 16/11) vs placebo (mujeres que nunca tienen hijo menor de 5, 28) y todas las mujeres (28)
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 11})
AZUL, NARANJA, AQUA = '#2a78d6', '#eb6834', '#1baf7a'
c = pd.read_csv('RIS/20261123/coefs_extra.csv')
c16 = pd.read_csv('RIS/20261116/coefs_todos_corregido.csv')
g = 'RIS/20261123/graficos/'

def serie(base, archivo, modelo, outcome):
    d = base[(base.archivo == archivo) & (base.modelo == modelo) & (base.outcome == outcome) & (base.k >= -5)]
    return d.sort_values('k')

def grafico(series, escala, ylab, salida, titulo=''):
    fig, ax = plt.subplots(figsize=(8.5, 4.8))
    desp = {1: [0], 2: [-0.15, 0.15], 3: [-0.22, 0, 0.22]}[len(series)]
    for (d, etiqueta, color), dx in zip(series, desp):
        ax.errorbar(d.k + dx, d.b * escala, yerr=1.96 * d.se * escala, fmt='o', color=color, ms=7, mec='white', elinewidth=2, capsize=0, label=etiqueta)
    ax.axhline(0, color='grey', lw=1)
    ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
    ax.set_xticks(range(-5, 10)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
    ax.set_xlabel('Años desde la apertura del primer jardín (k)')
    ax.set_ylabel(ylab)
    ax.set_title(titulo, fontsize=12, loc='left')
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True)
    ax.spines[['top', 'right']].set_visible(False)
    if len(series) > 1:
        ax.legend(frameon=False, loc='upper left')
    fig.tight_layout()
    fig.savefig(salida + '.png', dpi=150)
    fig.savefig(salida + '.pdf')
    plt.close(fig)

madres_e = serie(c16, 'coefs_lab_corregido', 'sa_w', 'empleo_formal')
madres_i = serie(c16, 'coefs_lab_corregido', 'sa_w', 'ingreso_real')
plac_e = serie(c, 'coefs_todas_extra', 'sa_w_sinh5', 'empleo_formal')
plac_i = serie(c, 'coefs_todas_extra', 'sa_w_sinh5', 'ingreso_real')
todas_e = serie(c, 'coefs_todas_extra', 'sa_w_todas', 'empleo_formal')
todas_i = serie(c, 'coefs_todas_extra', 'sa_w_todas', 'ingreso_real')

grafico([(madres_e, 'Madres (muestra principal)', AZUL), (plac_e, 'Placebo: mujeres que nunca tienen hijo menor de 5', NARANJA)],
        100, 'Efecto en empleo formal (pp)', g + 'placebo_empleo', 'Empleo: madres vs. placebo sin hijo menor de 5 (02 y 28)')
grafico([(madres_i, 'Madres (muestra principal)', AZUL), (plac_i, 'Placebo: mujeres que nunca tienen hijo menor de 5', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'placebo_ingreso', 'Ingreso con ceros: madres vs. placebo sin hijo menor de 5 (02 y 28)')
grafico([(todas_e, '', AQUA)], 100, 'Efecto en empleo formal, todas las mujeres (pp)', g + 'todas_empleo', 'Empleo: todas las mujeres de 18 a 49 cada año (28)')
grafico([(todas_i, '', AQUA)], 1 / 1000, 'Efecto en ingreso, todas las mujeres (miles de $)', g + 'todas_ingreso', 'Ingreso con ceros: todas las mujeres de 18 a 49 cada año (28)')

# 2b: balanceada, fertilidad, n de mujeres, mudanzas
bal_e = serie(c, 'coefs_todas_extra', 'sa_w_bal_todas', 'empleo_formal')
grafico([(todas_e, 'Todas las mujeres (18–49 cada año)', AQUA), (bal_e, 'Balanceada (las 11 años en la muestra)', AZUL)],
        100, 'Efecto en empleo formal (pp)', g + 'todas_bal_empleo', 'Empleo: todas las mujeres vs. balanceada (28)')
grafico([(serie(c16, 'coefs_fert_corregido', 'sa_w', 'tuvo_hijo'), 'Muestra de fertilidad (01)', AZUL),
         (serie(c, 'coefs_todas_extra', 'sa_w_todas', 'tuvo_hijo'), 'Todas las mujeres (28)', AQUA)],
        100, 'Efecto en % de mujeres que tiene un hijo ese año (pp)', g + 'todas_fertilidad', 'Fertilidad: tuvo un hijo ese año (01 y 28)')
# n de mujeres: el coeficiente es una diferencia en logaritmos; se pasa a % exacto con exp(b) - 1 (también los extremos del IC)
import numpy as np
fig, ax = plt.subplots(figsize=(8.5, 4.8))
for (d, etiqueta, color), dx in zip([(serie(c16, 'coefs_lab_corregido', 'sa_mov', 'ln_n_mujeres'), 'Madres de la muestra laboral (02)', AZUL),
                                     (serie(c, 'coefs_todas_extra', 'sa_mov_todas', 'ln_n_mujeres'), 'Todas las mujeres (28)', AQUA)], [-0.15, 0.15]):
    y = 100 * (np.exp(d.b) - 1); lo = 100 * (np.exp(d.b - 1.96 * d.se) - 1); hi = 100 * (np.exp(d.b + 1.96 * d.se) - 1)
    ax.errorbar(d.k + dx, y, yerr=[y - lo, hi - y], fmt='o', color=color, ms=7, mec='white', elinewidth=2, capsize=0, label=etiqueta)
ax.axhline(0, color='grey', lw=1); ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
ax.set_xticks(range(-5, 10)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
ax.set_xlabel('Años desde la apertura del primer jardín (k)')
ax.set_ylabel('Diferencia en el número de mujeres de la UV (%)'); ax.set_title('Número de mujeres en la UV (02 y 28)', fontsize=12, loc='left')
ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
ax.legend(frameon=False, loc='upper left')
fig.tight_layout(); fig.savefig(g + 'todas_n_mujeres.png', dpi=150); fig.savefig(g + 'todas_n_mujeres.pdf'); plt.close(fig)
grafico([(serie(c, 'coefs_todas_extra', 'sa_mov18_todas', 'tasa_llegada'), 'Llegadas (% que llegó ese año)', AZUL),
         (serie(c, 'coefs_todas_extra', 'sa_mov18_todas', 'tasa_salida'), 'Salidas (% que se fue ese año)', NARANJA)],
        100, 'Efecto (pp), cohortes 2018–2024', g + 'todas_mudanzas', 'Llegadas y salidas de la UV, todas las mujeres (28)')
# Madres (muestra laboral), llegadas y salidas sin cohortes 2015-2017 (32 A)
grafico([(serie(c, 'coefs_robustez_extra', 'sa_mov18', 'tasa_llegada_lab'), 'Llegadas (% que llegó ese año)', AZUL),
         (serie(c, 'coefs_robustez_extra', 'sa_mov18', 'tasa_salida_lab'), 'Salidas (% que se fue ese año)', NARANJA)],
        100, 'Efecto (pp), cohortes 2018–2024', g + 'madres_mudanzas', 'Llegadas y salidas de la UV, madres (32 A)')
