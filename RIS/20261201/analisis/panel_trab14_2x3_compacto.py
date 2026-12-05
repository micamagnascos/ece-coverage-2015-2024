# Versión compacta del panel 2x3 (filas = grupo según empleo en 2014, columnas = resultado).
# Títulos solo en la fila de arriba y a la izquierda, eje X solo abajo, misma escala Y por columna. k de -5 a 8.
# No toca trab14_panel_2x3.png de Mica. Guarda trab14_panel_2x3_compacto.png/.pdf
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 10})
AZUL, NARANJO = '#2a78d6', '#e07b39'
c = pd.read_csv('RIS/20261201/coefs_trab14_meses.csv')
cols = [('empleo_formal', 100, 'Empleo formal (pp)'),
        ('ingreso_real', 1/1000, 'Ingreso con ceros (miles de \$)'),
        ('meses_todas', 1, 'Meses trabajados')]
filas = [('sa_w_tr14', AZUL, 'Trabajaban en 2014'), ('sa_w_notr14', NARANJO, 'No trabajaban en 2014')]
f, axs = plt.subplots(2, 3, figsize=(10, 4.6), sharex=True, sharey='col')
for i, (m, col, lab) in enumerate(filas):
    for j, (out, esc, tit) in enumerate(cols):
        a = axs[i, j]
        e = c[(c.modelo == m) & (c.outcome == out) & (c.k >= -5) & (c.k <= 8)].sort_values('k')
        a.errorbar(e.k, e.b * esc, yerr=1.96 * e.se * esc, fmt='o', color=col, ms=3.5, mec='white', elinewidth=1.4)
        a.axhline(0, color='grey', lw=0.8); a.axvline(-0.5, color='grey', lw=0.7, ls='--')
        a.grid(axis='y', color='#e5e5e5'); a.set_axisbelow(True)
        a.spines[['top', 'right']].set_visible(False)
        a.tick_params(labelsize=8.5)
        if i == 0: a.set_title(tit, fontsize=10.5)
        if j == 0: a.set_ylabel(lab, fontsize=10)
        if i == 1:
            a.set_xticks(range(-5, 9)); a.set_xticklabels(['≤−5'] + [str(x).replace('-', '−') for x in range(-4, 9)], fontsize=7.5)
for a in axs[1]: a.set_xlabel('Años desde la apertura (k)', fontsize=9)
f.tight_layout(h_pad=0.8, w_pad=1.0)
f.savefig('RIS/20261201/graficos/trab14_panel_2x3_compacto.png', dpi=220); f.savefig('RIS/20261201/graficos/trab14_panel_2x3_compacto.pdf')
