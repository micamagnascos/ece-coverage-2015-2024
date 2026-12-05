# Panel 1x3 de UV vecinas (do-file 31) vs efecto directo (02, 03), formato del informe (como trab14_panel_2x3_compacto).
# Columnas = matrícula, empleo, ingreso. Azul = UV que recibe el jardín, naranjo = UV vecina sin jardín. k de -5 a 9.
# Guarda entregas/entrega_AFG/vec_panel.png/.pdf
import pandas as pd, matplotlib.pyplot as plt
plt.rcParams.update({'font.family': 'serif', 'font.size': 10})
AZUL, NARANJO = '#2a78d6', '#e07b39'
c = pd.read_csv('RIS/20261123/coefs_extra.csv')
c16 = pd.read_csv('RIS/20261116/coefs_todos_corregido.csv')
def serie(base, archivo, modelo, outcome):
    d = base[(base.archivo == archivo) & (base.modelo == modelo) & (base.outcome == outcome) & (base.k >= -5) & (base.k <= 9)]
    return d.sort_values('k')
cols = [('Matrícula (pp)', 100, serie(c16, 'coefs_pe_corregido', 'sa_w', 'tasa_matricula'), serie(c, 'coefs_vec_extra', 'sa_vec', 'tasa_matricula')),
        ('Empleo formal (pp)', 100, serie(c16, 'coefs_lab_corregido', 'sa_w', 'empleo_formal'), serie(c, 'coefs_vec_extra', 'sa_vec', 'empleo_formal')),
        ('Ingreso con ceros (miles de \\$)', 1/1000, serie(c16, 'coefs_lab_corregido', 'sa_w', 'ingreso_real'), serie(c, 'coefs_vec_extra', 'sa_vec', 'ingreso_real'))]
f, axs = plt.subplots(1, 3, figsize=(10.5, 3.4), sharex=True)
for a, (tit, esc, dir_, vec) in zip(axs, cols):
    for d, col, dx, lab in [(dir_, AZUL, -0.15, 'UV que recibe el jardín'), (vec, NARANJO, 0.15, 'UV vecina sin jardín')]:
        a.errorbar(d.k + dx, d.b * esc, yerr=1.96 * d.se * esc, fmt='o', color=col, ms=3.5, mec='white', elinewidth=1.4, label=lab)
    a.axhline(0, color='grey', lw=0.8); a.axvline(-0.5, color='grey', lw=0.7, ls='--')
    a.grid(axis='y', color='#e5e5e5'); a.set_axisbelow(True)
    a.spines[['top', 'right']].set_visible(False)
    a.tick_params(labelsize=8.5); a.set_title(tit, fontsize=10.5)
    a.set_xticks(range(-5, 10)); a.set_xticklabels(['≤−5'] + [str(x).replace('-', '−') for x in range(-4, 10)], fontsize=6.8)
    a.set_xlabel('Años desde la apertura (k)', fontsize=9)
h, l = axs[0].get_legend_handles_labels()
f.legend(h, l, loc='lower center', ncol=2, frameon=False, fontsize=9, bbox_to_anchor=(0.5, -0.02))
f.tight_layout(rect=(0, 0.07, 1, 1), w_pad=1.0)
f.savefig('entregas/entrega_AFG/vec_panel.png', dpi=220); f.savefig('entregas/entrega_AFG/vec_panel.pdf')
