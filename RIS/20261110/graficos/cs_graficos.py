# Callaway-Sant'Anna (23 A, extracción 10/11) vs Sun-Abraham principal (extracción 04/11). Hasta k = 7, como los otros gráficos
import os, re, pandas as pd, matplotlib.pyplot as plt
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))  # corre desde RIS/20261110
plt.rcParams.update({'font.size':10,'axes.spines.top':False,'axes.spines.right':False,'axes.grid':True,'grid.color':'#e6e5e1','grid.linewidth':0.6})
AZUL, NARANJA, GRIS = '#2a78d6', '#d9822b', '#52514e'

# tablas estat event del log, en el orden en que se corrieron
txt = open('log_robustez_cs_20261103.txt', encoding='utf-8-sig').read().replace('\r', '')
bloques = txt.split('Event Study:Dynamic effects')[1:]
def tabla(b):
    f = re.findall(r'^\s+T([mp])(\d+) \|\s+(\S+)\s+(\S+)', b, re.M)
    return pd.DataFrame([{'k': (-1 if s=='m' else 1)*int(n), 'b': float(c), 'se': float(e)} for s, n, c, e in f])
cs = dict(zip(['empleo_formal', 'ingreso_rel', 'tasa_matricula', 'tuvo_hijo'], [tabla(b) for b in bloques]))
for d in cs.values():
    d.loc[len(d)] = {'k': -1, 'b': 0, 'se': 0}  # referencia

lab = pd.read_csv('../20261104/coefs_lab_entrada.csv')
pe = pd.read_csv('../20261104/coefs_pe_v60.csv')
fe = pd.read_csv('../20261104/coefs_fert_entr_v60cw.csv')

def es(ax, d, col, dx, lab_, esc, fmt):
    x = d[(d.k >= -5) & (d.k <= 7)].sort_values('k')  # k = 8 y 9 solo los aportan las cohortes 2015-2016; Tm6 de CS no se muestra
    ax.errorbar(x.k + dx, esc*x.b, yerr=1.96*esc*x.se, fmt=fmt, color=col, ms=5, elinewidth=1.6, capsize=0, label=lab_)

def graf(sa, c, esc, ylab, tit, archivo):
    fig, ax = plt.subplots(figsize=(8, 4.6))
    es(ax, sa, AZUL, -0.12, 'Sun-Abraham (principal)', esc, 'o')
    es(ax, c, NARANJA, 0.12, 'Callaway-Sant\'Anna', esc, '^')
    ax.axhline(0, color=GRIS, lw=0.8); ax.axvline(-0.5, color=GRIS, ls='--', lw=0.8)
    ax.set_xticks(range(-5, 8)); ax.set_xlabel('Años desde la apertura (k)'); ax.set_ylabel(ylab)
    h, l = ax.get_legend_handles_labels(); fig.legend(h, l, loc='lower center', ncol=2, frameon=False)
    fig.suptitle(tit, x=0.01, ha='left')
    fig.tight_layout(rect=(0, 0.07, 1, 1)); fig.savefig('graficos/' + archivo, dpi=200); plt.close(fig)

graf(pe[pe.modelo=='sa_w'], cs['tasa_matricula'], 100, 'Efecto en tasa de matrícula (pp)', 'Primera etapa: Sun-Abraham vs Callaway-Sant\'Anna (IC 95%, ref. k = −1)', 'cs_01_matricula.png')
graf(lab[(lab.modelo=='sa_w') & (lab.outcome=='empleo_formal')], cs['empleo_formal'], 100, 'Efecto en empleo formal (pp)', 'Empleo formal de las madres: Sun-Abraham vs Callaway-Sant\'Anna (IC 95%, ref. k = −1)', 'cs_02_empleo.png')
graf(lab[(lab.modelo=='sa_w') & (lab.outcome=='ingreso_rel')], cs['ingreso_rel'], 1, 'Efecto (% del ingreso promedio del año)', 'Ingreso con ceros: Sun-Abraham vs Callaway-Sant\'Anna (IC 95%, ref. k = −1)', 'cs_03_ingreso.png')
graf(fe[(fe.modelo=='sa_w_e14') & (fe.outcome=='tuvo_hijo')], cs['tuvo_hijo'], 100, 'Efecto en tuvo un hijo (pp)', 'Tuvo un hijo, 18–35 en 2014: Sun-Abraham vs Callaway-Sant\'Anna (IC 95%, ref. k = −1)', 'cs_04_tuvo_hijo.png')
print({k: len(v) for k, v in cs.items()})
