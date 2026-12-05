# Event study con muestra completa (sa_w) y balanceada (sa_w_bal) en el mismo panel,
# y barras de madres tratadas por k de la MUESTRA COMPLETA. Sin título interno (va en el caption de la tesis).
# No toca graficos_n_por_k.py ni sus salidas. Guarda en RIS/20261116/graficos/n_por_k/<salida>.png/.pdf
import sys, pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 11})
AZUL, NARANJO = '#2a78d6', '#e07b39'

c = pd.read_csv('RIS/20261116/coefs_todos_corregido.csv')
d = pd.read_csv('RIS/20261116/desc_todos_corregido.csv')
G = 'RIS/20261116/graficos/n_por_k/'

def graf(outcome, esc, ylab, salida, archivo='coefs_lab_corregido', desc='desc_lab_corregido', quien='madres'):
    def coefs(m):
        return c[(c.archivo == archivo) & (c.modelo == m) & (c.outcome == outcome) & (c.k >= -5)].sort_values('k')
    e, eb = coefs('sa_w'), coefs('sa_w_bal')
    t = d[(d.archivo == desc) & (d.tabla == 'cohorte_anio')].copy()
    tr = t[t.g1 > 0].copy(); tr['k'] = tr.anio - tr.g1
    n = tr[(tr.k >= -5) & (tr.k <= 9)].groupby('k').n.sum() / 1000
    ctr = t[t.g1 == 0]
    if ctr.n_entran.notna().any():
        nc, nt, por = ctr.n_entran.sum(), t.n_entran.sum(), ''
    else:
        nc, nt, por = ctr.groupby('anio').n.sum().mean(), t.groupby('anio').n.sum().mean(), ' (promedio por año)'
    f, (a, b) = plt.subplots(2, 1, figsize=(8.5, 6), sharex=True, gridspec_kw={'height_ratios': [3, 1]})
    d0 = 0.15
    a.errorbar(e.k - d0, e.b * esc, yerr=1.96 * e.se * esc, fmt='o', color=AZUL, ms=7, mec='white', elinewidth=2, label='Muestra completa')
    a.errorbar(eb.k + d0, eb.b * esc, yerr=1.96 * eb.se * esc, fmt='s', color=NARANJO, ms=6, mec='white', elinewidth=2, label='Muestra balanceada')
    a.axhline(0, color='grey', lw=1); a.axvline(-0.5, color='grey', lw=0.8, ls='--')
    a.set_ylabel(ylab); a.legend(frameon=False, loc='upper left')
    a.grid(axis='y', color='#e5e5e5'); a.set_axisbelow(True)
    a.spines[['top', 'right']].set_visible(False)
    b.bar(n.index, n.values, color='#bbbbbb', width=0.7)
    for k, v in n.items():
        b.text(k, v + n.max() * 0.03, f'{v:.0f}' if v >= 10 else f'{v:.1f}', ha='center', fontsize=8)
    b.axvline(-0.5, color='grey', lw=0.8, ls='--')
    b.set_ylabel(quien.capitalize() + ' tratadas\nmuestra completa\n(miles)', fontsize=9)
    b.set_ylim(0, n.max() * 1.3); b.spines[['top', 'right']].set_visible(False)
    b.set_xticks(range(-5, 10)); b.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
    b.set_xlabel('Años desde la apertura del primer jardín (k)')
    f.tight_layout(rect=(0, 0.04, 1, 1))
    f.text(0.01, 0.012, f'Control{por}: {nc/1000:.0f} mil {quien} de UVs que nunca reciben jardín, comparadas en todos los k. Total muestra completa: {nt/1000:.0f} mil {quien}.', fontsize=9, color='#555')
    f.savefig(G + salida + '.png', dpi=150); f.savefig(G + salida + '.pdf'); plt.close(f)

graf('empleo_formal', 100, 'Efecto en empleo formal (pp)', 'lab_empleo_ambas_n')

graf('meses_todas', 1, 'Efecto en meses trabajados', 'lab_meses_todas_ambas_n')
graf('ingreso_real', 1/1000, 'Efecto en ingreso laboral (miles de $)', 'lab_ingreso_real_ambas_n')
