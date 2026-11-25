# % de madres de la muestra laboral con hijo menor de 5, por año y por k; y primera etapa reescalada
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 11})
AZUL, NARANJA = '#2a78d6', '#eb6834'
g = 'RIS/20261123/graficos/'
dx = pd.read_csv('RIS/20261123/desc_extra_todo.csv', low_memory=False)
t = dx[dx.archivo == 'tend_pe_madres_extra'].copy()
t['trat'] = t.g1 > 0

def ejes(ax, xlab, ylab):
    ax.set_xlabel(xlab); ax.set_ylabel(ylab)
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True)
    ax.spines[['top', 'right']].set_visible(False)

# 1. Por año calendario, tratadas y control
a = t.groupby(['anio', 'trat'])[['n_h04', 'n_mujeres']].sum().reset_index()
a['pct'] = 100 * a.n_h04 / a.n_mujeres
fig, ax = plt.subplots(figsize=(8.5, 4.8))
c, tr = a[~a.trat], a[a.trat]
ax.plot(c.anio, c.pct, '-o', color=AZUL, lw=2, ms=7, mec='white', label='UV control (nunca reciben jardín)')
ax.plot(tr.anio, tr.pct, '-o', color=NARANJA, lw=2, ms=7, mec='white', label='UV tratadas')
for x, y in zip(c.anio, c.pct):
    ax.annotate(f'{y:.0f}%', (x, y), textcoords='offset points', xytext=(0, 9), ha='center', fontsize=9, color='#444')
ax.set_xticks(range(2014, 2025)); ax.set_ylim(0, 70)
ejes(ax, 'Año', '% de madres con hijo menor de 5'); ax.set_title('% de madres con hijo menor de 5, por año (muestra laboral, 36)', fontsize=12, loc='left')
ax.legend(frameon=False, loc='lower left')
fig.tight_layout(); fig.savefig(g + 'pct_hijo04_anio.png', dpi=150); fig.savefig(g + 'pct_hijo04_anio.pdf'); plt.close(fig)

# 2. Por año desde la apertura (solo tratadas), el mismo eje de los gráficos de efectos
tt = t[t.trat].copy(); tt['k'] = (tt.anio - tt.g1).clip(lower=-5)
# k <= -5 agrupado, igual que en la estimacion
b = tt.groupby('k')[['n_h04', 'n_mujeres']].sum().reset_index()
b['pct'] = 100 * b.n_h04 / b.n_mujeres
fig, ax = plt.subplots(figsize=(8.5, 4.8))
ax.plot(b.k, b.pct, '-o', color=NARANJA, lw=2, ms=7, mec='white')
for x, y in zip(b.k, b.pct):
    ax.annotate(f'{y:.0f}%', (x, y), textcoords='offset points', xytext=(0, 9), ha='center', fontsize=9, color='#444')
ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
ax.set_xticks(range(-5, 10)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)]); ax.set_ylim(0, 70)
ejes(ax, 'Años desde la apertura del primer jardín (k)', '% de madres tratadas con hijo menor de 5'); ax.set_title('% de madres tratadas con hijo menor de 5, por k (36)', fontsize=12, loc='left')
fig.tight_layout(); fig.savefig(g + 'pct_hijo04_k.png', dpi=150); fig.savefig(g + 'pct_hijo04_k.pdf'); plt.close(fig)

# 3. Primera etapa: efecto en todas las madres vs dividido por el % con hijo 0-4 en cada k
co = pd.read_csv('RIS/20261123/coefs_extra.csv')
d = co[(co.archivo == 'coefs_pe_madres_extra') & (co.k >= -5)].sort_values('k').merge(b[['k', 'pct']], on='k')
d['b2'] = d.b / (d.pct / 100); d['se2'] = d.se / (d.pct / 100)
fig, ax = plt.subplots(figsize=(8.5, 4.8))
ax.errorbar(d.k - 0.15, d.b * 100, yerr=1.96 * d.se * 100, fmt='o', color=AZUL, ms=7, mec='white', elinewidth=2, label='Efecto en todas las madres (el del gráfico original)')
ax.errorbar(d.k + 0.15, d.b2 * 100, yerr=1.96 * d.se2 * 100, fmt='o', color=NARANJA, ms=7, mec='white', elinewidth=2, label='Dividido por el % con hijo menor de 5 en ese k (aprox.)')
ax.axhline(0, color='grey', lw=1); ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
ax.set_xticks(range(-5, 10)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
ejes(ax, 'Años desde la apertura del primer jardín (k)', 'Efecto en % de madres con hijo matriculado (pp)'); ax.set_title('Primera etapa en las madres, reescalada por el % con hijo menor de 5 (36)', fontsize=12, loc='left')
ax.legend(frameon=False, loc='upper left')
fig.tight_layout(); fig.savefig(g + 'pe_madres_reescalado.png', dpi=150); fig.savefig(g + 'pe_madres_reescalado.pdf'); plt.close(fig)
print(d[['k', 'b', 'pct', 'b2']].round(4).to_string(index=False))
