# Bloque 29: madres que trabajaban / no trabajaban en 2014 (extraccion 01/12)
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 11})
AZUL, NARANJA = '#2a78d6', '#eb6834'
c = pd.read_csv('RIS/20261201/coefs_trab14_meses.csv')
g = 'RIS/20261201/graficos/'

def serie(modelo, outcome):
    return c[(c.modelo == modelo) & (c.outcome == outcome)].sort_values('k')

def grafico(series, escala, ylab, salida, titulo):
    fig, ax = plt.subplots(figsize=(8.5, 4.8))
    for (d, etiqueta, color), dx in zip(series, [-0.15, 0.15]):
        ax.errorbar(d.k + dx, d.b * escala, yerr=1.96 * d.se * escala, fmt='o', color=color, ms=7, mec='white', elinewidth=2, capsize=0, label=etiqueta)
    ax.axhline(0, color='grey', lw=1)
    ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
    ax.set_xticks(range(-5, 10)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
    ax.set_xlabel('Años desde la apertura del primer jardín (k)')
    ax.set_ylabel(ylab)
    ax.set_title(titulo, fontsize=12, loc='left')
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True)
    ax.spines[['top', 'right']].set_visible(False)
    ax.legend(frameon=False, loc='upper left')
    fig.tight_layout()
    fig.savefig(salida + '.png', dpi=150)
    fig.savefig(salida + '.pdf')
    plt.close(fig)

grafico([(serie('sa_w_tr14', 'ingreso_real'), 'Trabajaban en 2014', AZUL), (serie('sa_w_notr14', 'ingreso_real'), 'No trabajaban en 2014', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'trab14_ingreso', 'Ingreso con ceros: madres según si trabajaban en 2014 (29)')
grafico([(serie('sa_w_tr14', 'meses_todas'), 'Trabajaban en 2014', AZUL), (serie('sa_w_notr14', 'meses_todas'), 'No trabajaban en 2014', NARANJA)],
        1, 'Efecto en meses trabajados en el año (con ceros)', g + 'trab14_meses', 'Meses trabajados: madres según si trabajaban en 2014 (29)')

# Bloque 2: todas las mujeres de 18 a 35 en 2014 (28 nuevo), muestra completa y balanceada
t = pd.read_csv('RIS/20261201/coefs_todas_1835.csv')
def serie28(modelo, outcome):
    return t[(t.modelo == modelo) & (t.outcome == outcome)].sort_values('k')
grafico([(serie28('sa_w_todas', 'empleo_formal'), 'Todas (18 a 35 en 2014)', AZUL), (serie28('sa_w_bal_todas', 'empleo_formal'), 'Balanceada (los 11 años)', NARANJA)],
        100, 'Efecto en empleo formal (pp)', g + 'todas_empleo', 'Empleo: todas las mujeres de 18 a 35 en 2014 (28)')
grafico([(serie28('sa_w_todas', 'ingreso_real'), 'Todas (18 a 35 en 2014)', AZUL), (serie28('sa_w_bal_todas', 'ingreso_real'), 'Balanceada (los 11 años)', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'todas_ingreso', 'Ingreso con ceros: todas las mujeres de 18 a 35 en 2014 (28)')

# Bloque 3: placebo, mujeres que nunca tienen hijo menor de 5 (28 nuevo), completa y balanceada
grafico([(serie28('sa_w_sinh5', 'empleo_formal'), 'Placebo (18 a 35 en 2014)', AZUL), (serie28('sa_w_bal_sinh5', 'empleo_formal'), 'Placebo balanceado (los 11 años)', NARANJA)],
        100, 'Efecto en empleo formal (pp)', g + 'placebo_empleo', 'Empleo: placebo, mujeres que nunca tienen hijo menor de 5 (28)')
grafico([(serie28('sa_w_sinh5', 'ingreso_real'), 'Placebo (18 a 35 en 2014)', AZUL), (serie28('sa_w_bal_sinh5', 'ingreso_real'), 'Placebo balanceado (los 11 años)', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'placebo_ingreso', 'Ingreso con ceros: placebo, mujeres que nunca tienen hijo menor de 5 (28)')

# Trabajaban en 2014: ingreso a nivel UV (01/12) vs EF de mujer (sa_indm_tr14, extraccion 23/11)
viejo = pd.read_csv('RIS/20261123/coefs_extra.csv')
indm = viejo[(viejo.archivo == 'coefs_trab14_extra') & (viejo.modelo == 'sa_indm_tr14') & (viejo.outcome == 'ingreso_real')].sort_values('k')
grafico([(serie('sa_w_tr14', 'ingreso_real'), 'Nivel UV', AZUL), (indm, 'Efecto fijo de mujer', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'trab14_ingreso_uv_vs_indm', 'Ingreso con ceros, madres que trabajaban en 2014: nivel UV vs. EF de mujer (29)')

# Panel 1x3: madres segun si trabajaban en 2014 (sin k=9, pocas UV)
def panel_ax(ax, series, escala, ylab, titulo):
    for (d, etiqueta, color), dx in zip(series, [-0.15, 0.15]):
        d = d[d.k <= 8]
        ax.errorbar(d.k + dx, d.b * escala, yerr=1.96 * d.se * escala, fmt='o', color=color, ms=5, mec='white', elinewidth=1.6, capsize=0, label=etiqueta)
    ax.axhline(0, color='grey', lw=1)
    ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
    ax.set_xticks(range(-5, 9)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 9)], fontsize=9)
    ax.set_xlabel('Años desde la apertura (k)', fontsize=10)
    ax.set_ylabel(ylab, fontsize=10)
    ax.set_title(titulo, fontsize=11, loc='left')
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True)
    ax.spines[['top', 'right']].set_visible(False)

fig, axs = plt.subplots(1, 3, figsize=(17, 5))
tr, no = 'Trabajaban en 2014', 'No trabajaban en 2014'
panel_ax(axs[0], [(serie('sa_w_tr14', 'empleo_formal'), tr, AZUL), (serie('sa_w_notr14', 'empleo_formal'), no, NARANJA)], 100, 'Empleo formal (pp)', 'A. Empleo formal')
panel_ax(axs[1], [(serie('sa_w_tr14', 'ingreso_real'), tr, AZUL), (serie('sa_w_notr14', 'ingreso_real'), no, NARANJA)], 1 / 1000, 'Ingreso con ceros (miles de $ al mes)', 'B. Ingreso con ceros')
panel_ax(axs[2], [(serie('sa_w_tr14', 'meses_todas'), tr, AZUL), (serie('sa_w_notr14', 'meses_todas'), no, NARANJA)], 1, 'Meses trabajados en el año', 'C. Meses trabajados (con ceros)')
axs[0].legend(frameon=False, loc='upper left', fontsize=9)
fig.tight_layout()
fig.savefig(g + 'trab14_panel.png', dpi=150)
fig.savefig(g + 'trab14_panel.pdf')
plt.close(fig)

# Panel 2x3 (solo para revisar): arriba trabajaban, abajo no trabajaban, sin k=9
fig, axs = plt.subplots(2, 3, figsize=(17, 9), sharex=True)
res = [('empleo_formal', 100, 'Empleo formal (pp)'), ('ingreso_real', 1 / 1000, 'Ingreso con ceros (miles de $)'), ('meses_todas', 1, 'Meses trabajados')]
for fila, (mod, nom, color) in enumerate([('sa_w_tr14', 'Trabajaban en 2014', AZUL), ('sa_w_notr14', 'No trabajaban en 2014', NARANJA)]):
    for col, (out, esc, ylab) in enumerate(res):
        d = serie(mod, out)
        d = d[d.k <= 8]
        ax = axs[fila, col]
        ax.errorbar(d.k, d.b * esc, yerr=1.96 * d.se * esc, fmt='o', color=color, ms=5, mec='white', elinewidth=1.6, capsize=0)
        ax.axhline(0, color='grey', lw=1); ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
        ax.set_title(nom + ', ' + ylab.split(' (')[0].lower(), fontsize=11, loc='left')
        ax.set_ylabel(ylab, fontsize=10)
        ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True)
        ax.spines[['top', 'right']].set_visible(False)
for col in range(3):
    lo = min(axs[0, col].get_ylim()[0], axs[1, col].get_ylim()[0]); hi = max(axs[0, col].get_ylim()[1], axs[1, col].get_ylim()[1])
    axs[0, col].set_ylim(lo, hi); axs[1, col].set_ylim(lo, hi)
for ax in axs[1]:
    ax.set_xticks(range(-5, 9)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 9)], fontsize=9)
    ax.set_xlabel('Años desde la apertura (k)', fontsize=10)
fig.tight_layout()
fig.savefig(g + 'trab14_panel_2x3.png', dpi=150)
