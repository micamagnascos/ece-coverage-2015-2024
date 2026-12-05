# Panel de 3 figuras (empleo, ingreso con ceros, meses con ceros) para madres que trabajaban y no trabajaban en 2014.
# Sun-Abraham ponderado (sa_w_tr14, sa_w_notr14). Sin barras de n ni título interno. No toca graficos_29.py.
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 10})
AZUL, NARANJO = '#2a78d6', '#e07b39'
c = pd.read_csv('RIS/20261201/coefs_trab14_meses.csv')
paneles = [('empleo_formal', 100, 'A. Empleo formal (pp)'),
           ('ingreso_real', 1/1000, 'B. Ingreso laboral con ceros (miles de $ al mes)'),
           ('meses_todas', 1, 'C. Meses trabajados con ceros')]
f, axs = plt.subplots(3, 1, figsize=(8, 9.5), sharex=True)
d0 = 0.15
for a, (out, esc, tit) in zip(axs, paneles):
    for m, col, mk, lab, dx in [('sa_w_tr14', AZUL, 'o', 'Trabajaban en 2014', -d0), ('sa_w_notr14', NARANJO, 's', 'No trabajaban en 2014', d0)]:
        e = c[(c.modelo == m) & (c.outcome == out) & (c.k >= -5)].sort_values('k')
        a.errorbar(e.k + dx, e.b * esc, yerr=1.96 * e.se * esc, fmt=mk, color=col, ms=6, mec='white', elinewidth=1.8, label=lab)
    a.axhline(0, color='grey', lw=1); a.axvline(-0.5, color='grey', lw=0.8, ls='--')
    a.set_title(tit, fontsize=11, loc='left')
    a.grid(axis='y', color='#e5e5e5'); a.set_axisbelow(True)
    a.spines[['top', 'right']].set_visible(False)
axs[0].legend(frameon=False, loc='upper left')
axs[-1].set_xticks(range(-5, 10)); axs[-1].set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
axs[-1].set_xlabel('Años desde la apertura del primer jardín (k)')
f.tight_layout()
f.savefig('RIS/20261201/graficos/trab14_panel.png', dpi=150); f.savefig('RIS/20261201/graficos/trab14_panel.pdf')
