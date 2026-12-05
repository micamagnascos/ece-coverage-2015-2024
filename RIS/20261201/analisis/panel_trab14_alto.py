# Variante de prueba del panel trab14: 3 paneles lado a lado, más alto y con letra más grande.
# No toca el trab14_panel.png de Mica. Guarda trab14_panel_alto.png/.pdf. k de -5 a 8 (se omite k = 9).
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 12})
AZUL, NARANJO = '#2a78d6', '#e07b39'
c = pd.read_csv('RIS/20261201/coefs_trab14_meses.csv')
paneles = [('empleo_formal', 100, 'Empleo formal (pp)'),
           ('ingreso_real', 1/1000, 'Ingreso con ceros (miles de \$ al mes)'),
           ('meses_todas', 1, 'Meses trabajados en el año')]
f, axs = plt.subplots(1, 3, figsize=(13.5, 4.6))
d0 = 0.17
for a, (out, esc, ylab) in zip(axs, paneles):
    for m, col, lab, dx in [('sa_w_tr14', AZUL, 'Trabajaban en 2014', -d0), ('sa_w_notr14', NARANJO, 'No trabajaban en 2014', d0)]:
        e = c[(c.modelo == m) & (c.outcome == out) & (c.k >= -5) & (c.k <= 8)].sort_values('k')
        a.errorbar(e.k + dx, e.b * esc, yerr=1.96 * e.se * esc, fmt='o', color=col, ms=5, mec='white', elinewidth=1.8, label=lab)
    a.axhline(0, color='grey', lw=1); a.axvline(-0.5, color='grey', lw=0.8, ls='--')
    a.set_ylabel(ylab)
    a.grid(axis='y', color='#e5e5e5'); a.set_axisbelow(True)
    a.spines[['top', 'right']].set_visible(False)
    a.set_xticks(range(-5, 9)); a.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 9)], fontsize=9)
    a.set_xlabel('Años desde la apertura (k)')
axs[0].legend(frameon=False, loc='upper left', fontsize=10.5)
f.tight_layout()
f.savefig('RIS/20261201/graficos/trab14_panel_alto.png', dpi=200); f.savefig('RIS/20261201/graficos/trab14_panel_alto.pdf')
