# Figuras de HonestDiD para el anexo de la tesis (formato del informe, como panel_vecinas.py).
# Tendencia lineal ajustada a los coeficientes previos y extendida después de la apertura (16/11).
# Guarda entregas/entrega_AFG/E_honestdid.png/.pdf y honestdid_empleo_con_bin.png/.pdf
import numpy as np, pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 10})
AZUL, NARANJO = '#2a78d6', '#e07b39'
c16 = pd.read_csv('RIS/20261116/coefs_todos_corregido.csv')
out = 'entregas/entrega_AFG/'

def serie(archivo, outcome, kmin):
    d = c16[(c16.archivo == archivo) & (c16.modelo == 'sa_w') & (c16.outcome == outcome) & (c16.k >= kmin) & (c16.k <= 9)]
    return d.sort_values('k')

def etiquetas(a, kmin):
    ks = range(kmin, 10)
    a.set_xticks(list(ks))
    a.set_xticklabels([('≤−5' if k == -5 else str(k).replace('-', '−')) for k in ks], fontsize=7.5)

def panel(a, d, kfit, kmin, tit, esc=100):
    pre = d[(d.k <= -1) & (d.k >= kfit)]
    m, b0 = np.polyfit(pre.k, pre.b * esc, 1)
    kk = np.arange(kmin, 10)
    post = kk[kk >= -1]
    a.fill_between(post, 0, m * post + b0, color=NARANJO, alpha=0.12, lw=0)
    a.plot(kk, m * kk + b0, '--', color=NARANJO, lw=1.6, label='Tendencia previa extendida')
    a.errorbar(d.k, d.b * esc, yerr=1.96 * d.se * esc, fmt='o', color=AZUL, ms=4, mec='white', elinewidth=1.4, label='Efecto estimado')
    a.axhline(0, color='grey', lw=0.8); a.axvline(-0.5, color='grey', lw=0.7, ls='--')
    a.grid(axis='y', color='#e5e5e5'); a.set_axisbelow(True)
    a.spines[['top', 'right']].set_visible(False)
    a.tick_params(labelsize=8.5); a.set_title(tit, fontsize=10.5)
    etiquetas(a, kmin)
    a.set_xlabel('Años desde la apertura (k)', fontsize=9)
    return m

def guardar(f, axs, nombre):
    h, l = axs[0].get_legend_handles_labels()
    f.legend(h[::-1], l[::-1], loc='lower center', ncol=2, frameon=False, fontsize=9, bbox_to_anchor=(0.5, -0.02))
    f.tight_layout(rect=(0, 0.08, 1, 1), w_pad=1.5)
    f.savefig(out + nombre + '.png', dpi=220); f.savefig(out + nombre + '.pdf'); plt.close(f)

# Figura 1: matrícula, empleo e ingreso, tendencia con k = -4 a -1
f, axs = plt.subplots(1, 3, figsize=(10.5, 3.4))
m1 = panel(axs[0], serie('coefs_pe_corregido', 'tasa_matricula', -4), -4, -4, 'A. Matrícula (pp)')
m2 = panel(axs[1], serie('coefs_lab_corregido', 'empleo_formal', -4), -4, -4, 'B. Empleo formal (pp)')
m5 = panel(axs[2], serie('coefs_lab_corregido', 'ingreso_real', -4), -4, -4, 'C. Ingreso con ceros (miles de \\$)', esc=1/1000)
guardar(f, axs, 'E_honestdid')
print('pendientes fig 1:', round(m1, 3), round(m2, 3), round(m5, 3))

# Figura 2: empleo, sin y con el punto k <= -5
d = serie('coefs_lab_corregido', 'empleo_formal', -5)
f, axs = plt.subplots(1, 2, figsize=(9, 3.4), sharey=True)
m3 = panel(axs[0], d, -4, -5, 'A. Tendencia ajustada con k = −4 a −1')
m4 = panel(axs[1], d, -5, -5, 'B. Tendencia ajustada con k ≤ −5 a −1')
axs[0].set_ylabel('Empleo formal (pp)', fontsize=9)
guardar(f, axs, 'honestdid_empleo_con_bin')
print('pendientes fig 2:', round(m3, 3), round(m4, 3))
