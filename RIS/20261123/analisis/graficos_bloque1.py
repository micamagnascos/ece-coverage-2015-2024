# Bloque 1: primera etapa en las madres (36, 38), matrícula por nivel (37) y empleo vs primera etapa (LATE)
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 11})
AZUL, NARANJA = '#2a78d6', '#eb6834'
c = pd.read_csv('RIS/20261123/coefs_extra.csv')
c16 = pd.read_csv('RIS/20261116/coefs_todos_corregido.csv')

def serie(base, archivo, modelo, outcome):
    d = base[(base.archivo == archivo) & (base.modelo == modelo) & (base.outcome == outcome) & (base.k >= -5)]
    return d.sort_values('k')

def grafico(series, ylab, salida, titulo=''):
    fig, ax = plt.subplots(figsize=(8.5, 4.8))
    desp = [0] if len(series) == 1 else [-0.15, 0.15]
    for (d, etiqueta, color), dx in zip(series, desp):
        ax.errorbar(d.k + dx, d.b * 100, yerr=1.96 * d.se * 100, fmt='o', color=color, ms=7, mec='white', elinewidth=2, capsize=0, label=etiqueta)
    ax.axhline(0, color='grey', lw=1)
    ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
    ax.set_xticks(range(-5, 10)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
    ax.set_xlabel('Años desde la apertura del primer jardín (k)')
    ax.set_ylabel(ylab)
    ax.set_title(titulo, fontsize=12, loc='left')
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True)
    ax.spines[['top', 'right']].set_visible(False)
    if len(series) > 1:
        ax.legend(frameon=False, loc='upper left')
    fig.tight_layout()
    fig.savefig(salida + '.png', dpi=150)
    fig.savefig(salida + '.pdf')
    plt.close(fig)

g = 'RIS/20261123/graficos/'
grafico([(serie(c, 'coefs_pe_madres_extra', 'sa_w', 'tasa_madres_matric'), '', AZUL)],
        'Efecto en % de madres con hijo matriculado (pp)', g + 'pe_madres', 'Primera etapa en las madres: % con algún hijo matriculado (36)')
grafico([(serie(c, 'coefs_pe_madres_nivel_extra', 'sa_w', 'tasa_madres_sc'), 'Con hijo en sala cuna (0–2)', AZUL),
         (serie(c, 'coefs_pe_madres_nivel_extra', 'sa_w', 'tasa_madres_jd'), 'Con hijo en jardín (3–4)', NARANJA)],
        'Efecto en % de madres (pp)', g + 'pe_madres_nivel', 'Primera etapa en las madres por nivel: sala cuna y jardín (38)')
grafico([(serie(c, 'coefs_pe_nivel_extra', 'sa_w_salacuna', 'tasa_matricula'), 'Sala cuna (niños 0–2)', AZUL),
         (serie(c, 'coefs_pe_nivel_extra', 'sa_w_jardin', 'tasa_matricula'), 'Jardín (niños 3–4)', NARANJA)],
        'Efecto en la tasa de matrícula (pp)', g + 'pe_ninos_nivel', 'Matrícula de los niños por nivel: sala cuna y jardín (37)')
grafico([(serie(c, 'coefs_pe_madres_extra', 'sa_w', 'tasa_madres_matric'), 'Madres con hijo matriculado (primera etapa)', AZUL),
         (serie(c16, 'coefs_lab_corregido', 'sa_w', 'empleo_formal'), 'Madres con empleo formal', NARANJA)],
        'Efecto en % de madres (pp)', g + 'empleo_vs_pe_madres', 'Empleo vs. primera etapa en las mismas madres (02 y 36)')
