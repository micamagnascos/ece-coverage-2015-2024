# 23 B (extracción 10/11): UV con jardín en 2014 como control vs principal (extracción 04/11). Hasta k = 7
import os, pandas as pd, matplotlib.pyplot as plt
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))  # corre desde RIS/20261110
plt.rcParams.update({'font.size':10,'axes.spines.top':False,'axes.spines.right':False,'axes.grid':True,'grid.color':'#e6e5e1','grid.linewidth':0.6})
AZUL, VERDE, GRIS = '#2a78d6', '#3a9a5b', '#52514e'

lab = pd.read_csv('../20261104/coefs_lab_entrada.csv')
st = pd.read_csv('coefs_ctrl_stock.csv')

def es(ax, d, col, dx, lab_, fmt, esc):
    x = d[d.k <= 7].sort_values('k')  # k = 8 y 9 solo los aportan las cohortes 2015-2016: no se muestran
    ax.errorbar(x.k + dx, esc*x.b, yerr=1.96*esc*x.se, fmt=fmt, color=col, ms=5, elinewidth=1.6, capsize=0, label=lab_)

def graf(y, esc, ylab, tit, archivo):
    fig, ax = plt.subplots(figsize=(8, 4.6))
    es(ax, lab[(lab.modelo=='sa_w') & (lab.outcome==y)], AZUL, -0.12, 'Principal: control = nunca tratadas', 'o', esc)
    es(ax, st[st.outcome==y], VERDE, 0.12, 'Control = nunca tratadas + UV con jardín en 2014', 's', esc)
    ax.axhline(0, color=GRIS, lw=0.8); ax.axvline(-0.5, color=GRIS, ls='--', lw=0.8)
    ax.set_xticks(range(-5, 8)); ax.set_xlabel('Años desde la apertura (k)'); ax.set_ylabel(ylab)
    h, l = ax.get_legend_handles_labels(); fig.legend(h, l, loc='lower center', ncol=2, frameon=False)
    fig.suptitle(tit, x=0.01, ha='left')
    fig.tight_layout(rect=(0, 0.07, 1, 1)); fig.savefig('graficos/' + archivo, dpi=200); plt.close(fig)

graf('empleo_formal', 100, 'Efecto en empleo formal (pp)', 'Empleo formal: con y sin UV de stock como control (SA, IC 95%, ref. k = −1)', 'stock_01_empleo.png')
graf('ingreso_rel', 1, 'Efecto (% del ingreso promedio del año)', 'Ingreso con ceros: con y sin UV de stock como control (SA, IC 95%, ref. k = −1)', 'stock_02_ingreso.png')
