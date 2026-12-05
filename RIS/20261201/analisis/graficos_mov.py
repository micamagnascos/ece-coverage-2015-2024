# Llegadas y salidas (28, muestra 18-35 en 2014) y log n mujeres. Extraccion 01/12
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams['font.family'] = 'serif'
c = pd.read_csv('RIS/20261201/coefs_todas_1835.csv')
g = 'RIS/20261201/graficos/'
def ax_k(ax, d, color, titulo, ylab):
    ax.errorbar(d.k, d.b * 100, yerr=1.96 * d.se * 100, fmt='o', color=color, ms=6, mec='white', elinewidth=1.8, capsize=0)
    ax.axhline(0, color='grey', lw=1); ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
    ks = sorted(d.k)
    ax.set_xticks(ks); ax.set_xticklabels([('≤' if k == min(ks) else '') + str(k).replace('-', '−') for k in ks], fontsize=9)
    ax.set_xlabel('Años desde la apertura (k)'); ax.set_ylabel(ylab)
    ax.set_title(titulo, loc='left', fontsize=11)
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
fig, axs = plt.subplots(1, 3, figsize=(17, 5))
ax_k(axs[0], c[c.outcome == 'tasa_llegada'].sort_values('k'), '#2a78d6', 'A. Tasa de llegada (28)', 'pp')
ax_k(axs[1], c[c.outcome == 'tasa_salida'].sort_values('k'), '#eb6834', 'B. Tasa de salida (28)', 'pp')
ax_k(axs[2], c[c.outcome == 'ln_n_mujeres'].sort_values('k'), '#555555', 'C. Log número de mujeres (28)', 'cambio % aprox.')
fig.tight_layout()
fig.savefig(g + 'todas_mov_panel.png', dpi=150); fig.savefig(g + 'todas_mov_panel.pdf')
