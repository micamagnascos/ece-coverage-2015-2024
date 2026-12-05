# Anexo de tendencias paralelas (04/12). Reemplaza las figuras de panel_honestdid.py.
# Figura 1: matrícula, empleo, meses e ingreso, tendencia ajustada con k = -4 a -1 (el punto <= -5 se muestra pero no entra al ajuste).
# Figura 2: empleo, meses e ingreso (los que tienen k <= -5 alto), tendencia ajustada incluyendo el punto <= -5.
# Guarda entregas/entrega_AFG/E_tendencias_sin_bin y E_tendencias_con_bin (.png/.pdf)
import numpy as np, pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 10})
AZUL, NARANJO = '#2a78d6', '#e07b39'
c16 = pd.read_csv('RIS/20261116/coefs_todos_corregido.csv')
out = 'entregas/entrega_AFG/'

def serie(archivo, outcome):
    d = c16[(c16.archivo == archivo) & (c16.modelo == 'sa_w') & (c16.outcome == outcome) & (c16.k >= -5) & (c16.k <= 9)]
    return d.sort_values('k')

def panel(a, d, kfit, tit, esc=100):
    pre = d[(d.k <= -1) & (d.k >= kfit)]
    m, b0 = np.polyfit(pre.k, pre.b * esc, 1)
    kk = np.arange(-5, 10)
    post = np.linspace(-0.5, 9, 50)
    a.fill_between(post, 0, m * post + b0, color=NARANJO, alpha=0.12, lw=0)
    a.plot(kk, m * kk + b0, '--', color=NARANJO, lw=1.6, label='Tendencia previa extendida')
    a.errorbar(d.k, d.b * esc, yerr=1.96 * d.se * esc, fmt='o', color=AZUL, ms=4, mec='white', elinewidth=1.4, label='Efecto estimado')
    a.axhline(0, color='grey', lw=0.8); a.axvline(-0.5, color='grey', lw=0.7, ls='--')
    a.grid(axis='y', color='#e5e5e5'); a.set_axisbelow(True)
    a.spines[['top', 'right']].set_visible(False)
    a.tick_params(labelsize=8.5); a.set_title(tit, fontsize=10.5)
    a.set_xticks(list(kk))
    a.set_xticklabels([('≤−5' if k == -5 else str(k).replace('-', '−')) for k in kk], fontsize=7)
    a.set_xlabel('Años desde la apertura (k)', fontsize=9)
    return m

def guardar(f, axs, nombre):
    h, l = axs[0].get_legend_handles_labels()
    f.legend(h[::-1], l[::-1], loc='lower center', ncol=2, frameon=False, fontsize=9, bbox_to_anchor=(0.5, -0.01))
    f.tight_layout(rect=(0, 0.05, 1, 1), w_pad=1.5, h_pad=1.5)
    f.savefig(out + nombre + '.png', dpi=220); f.savefig(out + nombre + '.pdf'); plt.close(f)

mat = serie('coefs_pe_corregido', 'tasa_matricula')
emp = serie('coefs_lab_corregido', 'empleo_formal')
mes = serie('coefs_lab_corregido', 'meses_todas')
ing = serie('coefs_lab_corregido', 'ingreso_real')

# Figura 1: sin el punto <= -5 en el ajuste
f, axs = plt.subplots(2, 2, figsize=(9, 6.4))
m1 = panel(axs[0, 0], mat, -4, 'A. Matrícula (pp)')
m2 = panel(axs[0, 1], emp, -4, 'B. Empleo formal (pp)')
m3 = panel(axs[1, 0], mes, -4, 'C. Meses trabajados', esc=1)
m4 = panel(axs[1, 1], ing, -4, 'D. Ingreso laboral (miles de \\$)', esc=1/1000)
guardar(f, axs.ravel(), 'E_tendencias_sin_bin')
print('pendientes sin bin (mat, emp, meses, ing):', round(m1, 3), round(m2, 3), round(m3, 3), round(m4, 2))

# Figura 2: con el punto <= -5 en el ajuste
f, axs = plt.subplots(1, 3, figsize=(12, 3.6))
m5 = panel(axs[0], emp, -5, 'A. Empleo formal (pp)')
m6 = panel(axs[1], mes, -5, 'B. Meses trabajados', esc=1)
m7 = panel(axs[2], ing, -5, 'C. Ingreso laboral (miles de \\$)', esc=1/1000)
guardar(f, axs, 'E_tendencias_con_bin')
print('pendientes con bin (emp, meses, ing):', round(m5, 3), round(m6, 3), round(m7, 2))
