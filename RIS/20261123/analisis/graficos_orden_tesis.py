# Orden de nacimiento (do-file 30) para la tesis: 1°, 2° y 3°+ en el mismo panel, con barras de mujeres tratadas por k
# (mismo conteo y misma nota que fert_tuvo_hijo_ambas_n). Sin título interno. No toca orden_flujos ni los n_por_k originales.
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 11})
c = pd.read_csv('RIS/20261123/coefs_extra.csv')
d = pd.read_csv('RIS/20261116/desc_todos_corregido.csv')
G = 'RIS/20261123/graficos/n_por_k/'
series = [('tuvo_1ro', 'Primer hijo', '#2a78d6', 'o'), ('tuvo_2do', 'Segundo hijo', '#e07b39', 's'), ('tuvo_3mas', 'Tercero o más', '#1baf7a', 'D')]
t = d[(d.archivo == 'desc_fert_corregido') & (d.tabla == 'cohorte_anio')].copy()
tr = t[t.g1 > 0].copy(); tr['k'] = tr.anio - tr.g1
n = tr[(tr.k >= -5) & (tr.k <= 9)].groupby('k').n.sum() / 1000
nc, nt = t[t.g1 == 0].n_entran.sum(), t.n_entran.sum()
f, (a, b) = plt.subplots(2, 1, figsize=(8.5, 6), sharex=True, gridspec_kw={'height_ratios': [3, 1]})
for i, (y, lab, col, m) in enumerate(series):
    e = c[(c.archivo == 'coefs_orden_extra') & (c.modelo == 'sa_w') & (c.outcome == y) & (c.k >= -5)].sort_values('k')
    a.errorbar(e.k + (i - 1) * 0.22, e.b * 100, yerr=1.96 * e.se * 100, fmt=m, color=col, ms=6, mec='white', elinewidth=2, label=lab)
a.axhline(0, color='grey', lw=1); a.axvline(-0.5, color='grey', lw=0.8, ls='--')
a.set_ylabel('Efecto en tener ese hijo ese año (pp)'); a.legend(frameon=False, loc='lower left', ncol=3)
a.grid(axis='y', color='#e5e5e5'); a.set_axisbelow(True); a.spines[['top', 'right']].set_visible(False)
b.bar(n.index, n.values, color='#bbbbbb', width=0.7)
for k, v in n.items():
    b.text(k, v + n.max() * 0.03, f'{v:.0f}' if v >= 10 else f'{v:.1f}', ha='center', fontsize=8)
b.axvline(-0.5, color='grey', lw=0.8, ls='--')
b.set_ylabel('Mujeres tratadas\n(miles)', fontsize=9)
b.set_ylim(0, n.max() * 1.3); b.spines[['top', 'right']].set_visible(False)
b.set_xticks(range(-5, 10)); b.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
b.set_xlabel('Años desde la apertura del primer jardín (k)')
f.tight_layout(rect=(0, 0.04, 1, 1))
f.text(0.01, 0.012, f'Control: {nc/1000:.0f} mil mujeres de UVs que nunca reciben jardín, comparadas en todos los k. Total: {nt/1000:.0f} mil mujeres.', fontsize=9, color='#555')
f.savefig(G + 'orden_flujos_n.png', dpi=150); f.savefig(G + 'orden_flujos_n.pdf'); plt.close(f)
