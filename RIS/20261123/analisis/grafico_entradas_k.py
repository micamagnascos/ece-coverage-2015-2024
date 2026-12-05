# Entradas a la muestra laboral por k: % que entra (cohorte) menos % que entra (control) ese año
# Datos crudos de desc_lab / cohorte_anio (extraccion 16/11). Sin controles ni errores estandar.
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 11})
d = pd.read_csv('RIS/20261116/desc_todos_corregido.csv', low_memory=False)
x = d[(d.archivo == 'desc_lab_corregido') & (d.tabla == 'cohorte_anio')].dropna(subset=['n_entran'])
x = x[x.anio > 2014].copy()
x['p'] = 100 * x.n_entran / x.n
ctrl = x[x.g1 == 0].set_index('anio').p
t = x[x.g1 > 0].copy()
t['dif'] = t.p - t.anio.map(ctrl)
t['k'] = (t.anio - t.g1).clip(lower=-5)
t.to_csv('RIS/20261123/analisis/entradas_por_k.csv', index=False)

fig, ax = plt.subplots(figsize=(8.5, 4.8))
for g, s in t.groupby('g1'):
    s = s.groupby('k').apply(lambda z: (z.dif * z.n).sum() / z.n.sum())
    ax.plot(s.index, s.values, color='#bbbbbb', lw=1, marker='o', ms=3)
    ax.annotate(str(int(g)), (s.index[-1], s.values[-1]), fontsize=7, color='#888888', xytext=(3, 0), textcoords='offset points')
prom = t.groupby('k').apply(lambda z: (z.dif * z.n).sum() / z.n.sum())
ax.plot(prom.index, prom.values, color='#2a78d6', lw=2.5, marker='o', ms=7, mec='white', label='Promedio (ponderado por madres)')
ax.axhline(0, color='grey', lw=1); ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
ax.set_xticks(range(-5, 10)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
ax.set_xlabel('Años desde la apertura del primer jardín (k)')
ax.set_ylabel('% que entra, tratadas − control (pp)')
ax.set_title('Entradas a la muestra laboral por k, cada cohorte vs. control (crudo, desc 16/11)', fontsize=12, loc='left')
ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
ax.legend(frameon=False, loc='upper left')
fig.tight_layout(); fig.savefig('RIS/20261123/graficos/entradas_por_k.png', dpi=150); fig.savefig('RIS/20261123/graficos/entradas_por_k.pdf')
print(prom.round(2))
