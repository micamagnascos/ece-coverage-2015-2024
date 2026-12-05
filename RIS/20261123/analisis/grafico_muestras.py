# Grafico para la lamina de muestras: cuantas mujeres hay cada año y cuantas entran (descriptivas del 16/11)
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 12})
AZUL, CELESTE, NARANJA = '#2a78d6', '#a9c9f0', '#eb6834'
d = pd.read_csv('RIS/20261116/desc_todos_corregido.csv', low_memory=False)

def datos(archivo):
    n = d[(d.archivo == archivo) & (d.tabla == 'por_anio')].groupby('anio')[['n', 'n_bal']].sum()
    e = d[(d.archivo == archivo) & (d.tabla == 'cohorte_anio')].groupby('anio').n_entran.sum()
    n['entran'] = e
    n.index = n.index.astype(int)
    return n / 1000

lab = datos('desc_lab_corregido')
fer = datos('desc_fert_corregido')

fig, ax = plt.subplots(2, 2, figsize=(10, 6), sharex=True, gridspec_kw={'height_ratios': [1.6, 1]})
for j, (x, titulo) in enumerate([(lab, 'Madres (muestra laboral)'), (fer, 'Mujeres de 18 a 35 en 2014 (fertilidad)')]):
    a = ax[0, j]
    a.bar(x.index, x.n_bal, color=AZUL, width=0.75, label='Las mismas los 11 años')
    a.bar(x.index, x.n - x.n_bal, bottom=x.n_bal, color=CELESTE, width=0.75, label='Las demás')
    for anio in (2014, 2024):
        a.annotate(f'{x.n[anio]:.0f} mil', (anio, x.n[anio]), textcoords='offset points', xytext=(0, 4), ha='center', fontsize=11)
    a.set_ylim(0, 850); a.set_title(titulo, fontsize=13)
    b = ax[1, j]
    e = x.entran.drop(2014)
    b.bar(e.index, e, color=NARANJA, width=0.75)
    for anio in (2020, 2022, 2024):
        b.annotate(f'{e[anio]:.0f}', (anio, e[anio]), textcoords='offset points', xytext=(0, 3), ha='center', fontsize=11)
    b.set_ylim(0, 120)
    b.set_xticks(range(2014, 2025, 2))
    for z in (a, b):
        z.grid(axis='y', color='#e5e5e5'); z.set_axisbelow(True)
        z.spines[['top', 'right']].set_visible(False)
ax[0, 0].set_ylabel('Mujeres cada año (miles)')
ax[1, 0].set_ylabel('Entran ese año (miles)')
ax[0, 0].legend(frameon=False, loc='upper left', fontsize=11)
fig.tight_layout()
fig.savefig('slides/figs_20261126/M_muestras_anio.png', dpi=150)
plt.close(fig)
