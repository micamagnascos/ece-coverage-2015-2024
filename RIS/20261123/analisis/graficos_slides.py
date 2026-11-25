# Graficos para la presentacion del 26/11 (sin titulo dentro: el titulo va en la lamina). Salida: slides/figs_20261126/
exec(open('RIS/20261123/analisis/graficos_bloque2.py', encoding='utf-8').read().split("madres_e = serie")[0])
import numpy as np
plt.rcParams.update({'font.size': 13})
g = 'slides/figs_20261126/'

# Linea gris oscuro antes de k = 8 (solo en graficos donde k = 8-9 se ven muy distintos):
# esos puntos los estiman solo las cohortes 2015-2016 (datos hasta 2024)
def gris(ax):
    y0, y1 = ax.get_ylim(); ax.set_ylim(y0, y1 + 0.12 * (y1 - y0))
    ax.axvline(7.5, color='#444', lw=1, ls='--')
    ax.text(8.5, 0.99, 'Solo cohortes\n2015–2016', transform=ax.get_xaxis_transform(), ha='center', va='top', fontsize=9.5, color='#444')

# Version para laminas: leyenda abajo, fuera del grafico (no tapa los puntos)
def grafico(series, escala, ylab, salida, titulo='', marca=False):
    fig, ax = plt.subplots(figsize=(8.5, 5.2))
    desp = {1: [0], 2: [-0.15, 0.15], 3: [-0.22, 0, 0.22]}[len(series)]
    for (d, etiqueta, color), dx in zip(series, desp):
        ax.errorbar(d.k + dx, d.b * escala, yerr=1.96 * d.se * escala, fmt='o', color=color, ms=7, mec='white', elinewidth=2, capsize=0, label=etiqueta)
    ax.axhline(0, color='grey', lw=1)
    ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
    if marca:
        gris(ax)
    ax.set_xticks(range(-5, 10)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
    ax.set_xlabel('Años desde la apertura del primer jardín (k)')
    ax.set_ylabel(ylab)
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True)
    ax.spines[['top', 'right']].set_visible(False)
    if len(series) > 1:
        ax.legend(frameon=False, loc='upper center', bbox_to_anchor=(0.5, -0.16), ncol=len(series), fontsize=11, handletextpad=0.3, columnspacing=1.2)
    fig.tight_layout()
    fig.savefig(salida + '.png', dpi=150)
    plt.close(fig)

# --- Seccion A: matricula ---
grafico([(serie(c16, 'coefs_pe_corregido', 'sa_w', 'tasa_matricula'), '', AZUL)],
        100, 'Efecto en la tasa de matrícula (pp)', g + 'A1_matricula')
grafico([(serie(c, 'coefs_pe_nivel_extra', 'sa_w_salacuna', 'tasa_matricula'), 'Sala cuna (niños de 0 a 2)', AZUL),
         (serie(c, 'coefs_pe_nivel_extra', 'sa_w_jardin', 'tasa_matricula'), 'Jardín (niños de 3 y 4)', NARANJA)],
        100, 'Efecto en la tasa de matrícula (pp)', g + 'A2_matricula_nivel')
grafico([(serie(c, 'coefs_pe_madres_extra', 'sa_w', 'tasa_madres_matric'), '', AZUL)],
        100, 'Efecto en % de madres con un hijo matriculado (pp)', g + 'A3_matricula_madres')
grafico([(serie(c16, 'coefs_pe_corregido', 'sa_w', 'tasa_matricula'), 'UV que recibe el jardín', AZUL),
         (serie(c, 'coefs_vec_extra', 'sa_vec', 'tasa_matricula'), 'UV vecina, sin jardín propio', NARANJA)],
        100, 'Efecto en la tasa de matrícula (pp)', g + 'A4_matricula_vecinas')

# % de madres tratadas con hijo menor de 5, por k (para la lamina A3)
dx = pd.read_csv('RIS/20261123/desc_extra_todo.csv', low_memory=False)
t = dx[(dx.archivo == 'tend_pe_madres_extra') & (dx.g1 > 0)].copy()
t['k'] = (t.anio - t.g1).clip(lower=-5)
b = t.groupby('k')[['n_h04', 'n_mujeres']].sum().reset_index()
b['pct'] = 100 * b.n_h04 / b.n_mujeres
fig, ax = plt.subplots(figsize=(8.5, 4.8))
ax.plot(b.k, b.pct, '-o', color=NARANJA, lw=2, ms=7, mec='white')
for x, y in zip(b.k, b.pct):
    if x in (-1, 0, 3, 6, 9):
        ax.annotate(f'{y:.0f}%', (x, y), textcoords='offset points', xytext=(0, 10), ha='center', fontsize=12, color='#444')
ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
ax.set_xticks(range(-5, 10)); ax.set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
ax.set_ylim(0, 70); ax.set_xlabel('Años desde la apertura del primer jardín (k)'); ax.set_ylabel('% de madres con hijo menor de 5')
ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
fig.tight_layout(); fig.savefig(g + 'A3_pct_hijo_menor5.png', dpi=150); plt.close(fig)

# --- Seccion B: empleo ---
emp = serie(c16, 'coefs_lab_corregido', 'sa_w', 'empleo_formal')
grafico([(emp, 'Muestra completa', AZUL),
         (serie(c16, 'coefs_lab_corregido', 'sa_w_bal', 'empleo_formal'), 'Balanceada (mismas madres los 11 años)', NARANJA)],
        100, 'Efecto en empleo formal (pp)', g + 'B1_empleo')
stock = pd.read_csv('RIS/20261110/coefs_ctrl_stock.csv')
stock = stock[(stock.outcome == 'empleo_formal') & (stock.k >= -5)].sort_values('k')
grafico([(emp, 'Control: nunca tratadas (principal)', AZUL),
         (stock, 'Control: nunca tratadas + UV con jardín en 2014', NARANJA)],
        100, 'Efecto en empleo formal (pp)', g + 'B2a_empleo_stock')
cs = pd.read_csv('RIS/20261123/coefs_cs_extra.csv')
d = cs[(cs.outcome == 'empleo_formal') & cs.termino.str.match(r'T[mp]\d')].copy()
d['k'] = d.termino.str[2:].astype(int) * d.termino.str[1].map({'m': -1, 'p': 1})
d = pd.concat([d, pd.DataFrame({'k': [-1], 'b': [0.0], 'se': [0.0]})]).sort_values('k')
emp6 = c16[(c16.archivo == 'coefs_lab_corregido') & (c16.modelo == 'sa_w') & (c16.outcome == 'empleo_formal') & c16.k.between(-5, 6)].sort_values('k')
fig, ax = plt.subplots(figsize=(8.5, 4.8))
for (dd, et, col), dx in zip([(emp6, 'Sun y Abraham, control: nunca tratadas', AZUL), (d, 'Callaway y Sant’Anna, control: todavía no tratadas', NARANJA)], [-0.15, 0.15]):
    ax.errorbar(dd.k + dx, dd.b * 100, yerr=1.96 * dd.se * 100, fmt='o', color=col, ms=7, mec='white', elinewidth=2, capsize=0, label=et)
ax.axhline(0, color='grey', lw=1); ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
ax.set_xticks(range(-6, 7)); ax.set_xticklabels(['−6', '≤−5 / −5'] + [str(i).replace('-', '−') for i in range(-4, 7)])
ax.set_xlabel('Años desde la apertura del primer jardín (k)'); ax.set_ylabel('Efecto en empleo formal (pp)')
ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
ax.legend(frameon=False, loc='upper left', fontsize=11)
fig.tight_layout(); fig.savefig(g + 'B2b_empleo_cs.png', dpi=150); plt.close(fig)
grafico([(emp, 'Madres (muestra laboral)', AZUL),
         (serie(c, 'coefs_todas_extra', 'sa_w_sinh5', 'empleo_formal'), 'Placebo: mujeres que nunca tienen hijo menor de 5', NARANJA)],
        100, 'Efecto en empleo formal (pp)', g + 'B3_placebo_empleo')
grafico([(serie(c, 'coefs_pe_madres_extra', 'sa_w', 'tasa_madres_matric'), 'Madres con un hijo matriculado', AZUL),
         (emp, 'Madres con empleo formal', NARANJA)],
        100, 'Efecto en % de madres (pp)', g + 'B4_empleo_vs_matricula')
grafico([(emp, 'Todas las madres', AZUL),
         (serie(c, 'coefs_trab14_extra', 'sa_w_tr14', 'empleo_formal'), 'Trabajaban en 2014', NARANJA),
         (serie(c, 'coefs_trab14_extra', 'sa_w_notr14', 'empleo_formal'), 'No trabajaban en 2014', AQUA)],
        100, 'Efecto en empleo formal (pp)', g + 'B5_empleo_trab14')

# B: efecto fijo de mujer (16/11) y madres segun 2014 con leyenda clara
grafico([(serie(c16, 'coefs_indm_lab_corregido', 'sa_indm_bal', 'empleo_formal'), '', NARANJA)],
        100, 'Efecto en empleo formal (pp)', g + 'B1b_empleo_efmujer')
grafico([(serie(c, 'coefs_trab14_extra', 'sa_w_tr14', 'empleo_formal'), 'Trabajaban en 2014', NARANJA),
         (serie(c, 'coefs_trab14_extra', 'sa_w_notr14', 'empleo_formal'), 'No trabajaban en 2014', AQUA)],
        100, 'Efecto en empleo formal (pp)', g + 'B5_empleo_trab14')

# Niveles crudos de empleo de las madres de 2014 (para el anexo)
dx = pd.read_csv('RIS/20261123/desc_extra_todo.csv', low_memory=False)
t = dx[dx.archivo == 'desc_trab14_extra'].copy()
t['trat'] = t.g1 > 0
t['e'] = t.empleo_formal * t.n_mujeres
fig, axs = plt.subplots(1, 2, figsize=(10, 4.6), sharey=True)
for ax, (titulo, x) in zip(axs, [('Trabajaban en 2014', t[t.trab14 == 1]), ('No trabajaban en 2014', t[t.trab14 == 0])]):
    a = x.groupby(['trat', 'anio'])[['e', 'n_mujeres']].sum().reset_index()
    a['emp'] = 100 * a.e / a.n_mujeres
    ctl, trt = a[~a.trat], a[a.trat]
    ax.plot(ctl.anio, ctl.emp, '-o', color=AZUL, lw=2, ms=6, mec='white', label='UV control')
    ax.plot(trt.anio, trt.emp, '-o', color=NARANJA, lw=2, ms=6, mec='white', label='UV tratadas')
    for xx, yy in zip(ctl.anio, ctl.emp):
        if xx in (2014, 2019, 2024):
            ax.annotate(f'{yy:.0f}%', (xx, yy), textcoords='offset points', xytext=(0, 9), ha='center', fontsize=11, color='#444')
    ax.set_title(titulo, fontsize=13)
    ax.set_xticks(range(2014, 2025, 2)); ax.set_ylim(0, 108); ax.set_xlabel('Año')
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
axs[0].set_ylabel('% con empleo formal')
axs[0].legend(frameon=False, loc='lower left')
fig.tight_layout(); fig.savefig(g + 'X_trab14_niveles.png', dpi=150); plt.close(fig)

# --- Seccion C: ingreso ---
ing = serie(c16, 'coefs_lab_corregido', 'sa_w', 'ingreso_real')
grafico([(ing, 'Muestra completa', AZUL),
         (serie(c16, 'coefs_lab_corregido', 'sa_w_bal', 'ingreso_real'), 'Balanceada (mismas madres los 11 años)', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'C1_ingreso')
grafico([(serie(c16, 'coefs_indm_lab_corregido', 'sa_indm_bal', 'ingreso_real'), '', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'C2_ingreso_efmujer', marca=True)
grafico([(serie(c, 'coefs_trab14_extra', 'sa_w_tr14', 'ingreso_real'), 'Nivel UV', AZUL),
         (serie(c, 'coefs_trab14_extra', 'sa_indm_tr14', 'ingreso_real'), 'Efecto fijo de mujer', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'C3_ingreso_trab14', marca=True)

# --- Seccion D: fertilidad ---
grafico([(serie(c16, 'coefs_fert_corregido', 'sa_w', 'tuvo_hijo'), 'Muestra completa', AZUL),
         (serie(c16, 'coefs_fert_corregido', 'sa_w_bal', 'tuvo_hijo'), 'Balanceada (mismas mujeres los 11 años)', NARANJA)],
        100, 'Efecto en % que tuvo un hijo ese año (pp)', g + 'D1_tuvo_hijo', marca=True)
grafico([(serie(c, 'coefs_orden_extra', 'sa_w', 'tuvo_1ro'), 'Primer hijo', AZUL),
         (serie(c, 'coefs_orden_extra', 'sa_w', 'tuvo_2do'), 'Segundo hijo', NARANJA),
         (serie(c, 'coefs_orden_extra', 'sa_w', 'tuvo_3mas'), 'Tercero o más', AQUA)],
        100, 'Efecto en % que tuvo ese hijo ese año (pp)', g + 'D2_orden', marca=True)

# Acumulado (nac_acum) vs suma de los efectos en tuvo_hijo (deberian ser iguales)
exec(open('RIS/20261123/analisis/promedios.py', encoding='utf-8').read().split('def pesos_k')[0])
V16 = pd.read_csv('RIS/20261116/V_todos_corregido.csv')
dt, M = modelo(c16, V16, 'coefs_fert_corregido', 'sa_w', 'tuvo_hijo')
dd = dt[dt.k != -1].reset_index(drop=True)
filas = []
for k in range(0, 10):
    w = ((dd.k >= 0) & (dd.k <= k)).astype(float).values
    filas.append({'k': k, 'b': w @ dd.b.values, 'se': np.sqrt(w @ M @ w)})
suma = pd.concat([pd.DataFrame({'k': [-1], 'b': [0.0], 'se': [0.0]}), pd.DataFrame(filas)])
acum = serie(c16, 'coefs_fert_corregido', 'sa_w', 'nac_acum')
grafico([(acum, 'Nacimientos acumulados (estimado directo)', AZUL),
         (suma, 'Suma de los efectos en “tuvo un hijo ese año”', NARANJA)],
        100, 'Efecto (hijos por cada 100 mujeres)', g + 'D3_acumulado_vs_suma', marca=True)
print(suma.round(4).to_string())

# tuvo_hijo por hijos antes de 2014 (16/11, grupos fijos): para comparar con el orden de nacimiento
grafico([(serie(c16, 'coefs_fert_corregido', 'sa_w_h0', 'tuvo_hijo'), 'Sin hijos antes de 2014', AZUL),
         (serie(c16, 'coefs_fert_corregido', 'sa_w_h1', 'tuvo_hijo'), '1 hijo antes de 2014', NARANJA),
         (serie(c16, 'coefs_fert_corregido', 'sa_w_h2', 'tuvo_hijo'), '2 o más antes de 2014', AQUA)],
        100, 'Efecto en % que tuvo un hijo ese año (pp)', g + 'D2b_hijos_2014', marca=True)

# Ejemplo INVENTADO: por que una variable acumulada puede mostrar un "efecto" que no existe
# Tratadas tienen siempre 0,5 pp mas nacimientos; el jardin (2019) no cambia nada
anios = np.arange(2014, 2025)
tr, ct = np.full(11, 8.0), np.full(11, 7.5)
kk = np.arange(-5, 6)
fig, axs = plt.subplots(2, 2, figsize=(10, 6.4))
a = axs[0, 0]
a.plot(anios, tr, '-o', color=AZUL, lw=2, ms=6, mec='white', label='Tratadas')
a.plot(anios, ct, '-s', color=NARANJA, lw=2, ms=6, mec='white', label='Control')
a.set_ylim(6.5, 9); a.set_title('A. % que tuvo un hijo ese año', loc='left', fontsize=13)
a.text(2014.3, 6.75, 'Tratadas siempre 0,5 más.\nEl jardín (2019) no cambia nada.', fontsize=11)
a.legend(frameon=False, loc='upper left', fontsize=11, ncol=2)
a = axs[0, 1]
a.plot(anios, tr.cumsum(), '-o', color=AZUL, lw=2, ms=6, mec='white')
a.plot(anios, ct.cumsum(), '-s', color=NARANJA, lw=2, ms=6, mec='white')
a.set_title('B. Hijos acumulados por cada 100 mujeres', loc='left', fontsize=13)
a.text(2014.3, 70, 'La brecha crece 0,5 cada año', fontsize=11)
for a in axs[0]:
    a.axvline(2018.5, color='grey', lw=0.8, ls='--'); a.set_xticks(range(2014, 2025, 2))
for a, y, txt, t in [(axs[1, 0], np.zeros(11), 'Todo en cero: bien,\nno hay efecto', 'C. Estudio de eventos: % que tuvo un hijo'),
                     (axs[1, 1], 0.5 * (kk + 1), 'Parece pre-tendencia y "efecto",\npero el jardín no hizo nada', 'D. Estudio de eventos: hijos acumulados')]:
    a.plot(kk, y, 'o', color='#333', ms=7)
    a.axhline(0, color='grey', lw=1); a.axvline(-0.5, color='grey', lw=0.8, ls='--')
    a.set_ylim(-3, 3.4); a.set_xticks(range(-5, 6)); a.set_xlabel('k')
    a.set_title(t, loc='left', fontsize=13); a.text(-5, 1.9, txt, fontsize=11)
axs[1, 0].set_ylabel('Tratadas − control\n(respecto de k = −1)')
for a in axs.flat:
    a.spines[['top', 'right']].set_visible(False); a.grid(axis='y', color='#eeeeee'); a.set_axisbelow(True)
fig.tight_layout(); fig.savefig(g + 'D3_ejemplo_acumulado.png', dpi=150); plt.close(fig)

# --- Seccion E: placebo de ingreso ---
grafico([(ing, 'Madres (muestra laboral)', AZUL),
         (serie(c, 'coefs_todas_extra', 'sa_w_sinh5', 'ingreso_real'), 'Placebo: mujeres que nunca tienen hijo menor de 5', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'B3b_placebo_ingreso')

# --- Anexo: HonestDiD explicado (tendencia previa k = -4 a -1 extendida; 16/11) ---
fig, axs = plt.subplots(1, 2, figsize=(11, 4.2))
for ax, (arch, oc, tit) in zip(axs, [('coefs_pe_corregido', 'tasa_matricula', 'Matrícula: robusta'),
                                     ('coefs_lab_corregido', 'empleo_formal', 'Empleo: sensible')]):
    d = c16[(c16.archivo == arch) & (c16.modelo == 'sa_w') & (c16.outcome == oc) & (c16.k >= -4)].sort_values('k')
    pre = d[d.k <= -1]
    m, b0 = np.polyfit(pre.k, pre.b * 100, 1)
    kk2 = np.arange(-4, 10)
    ax.fill_between(kk2[kk2 >= -1], 0, m * kk2[kk2 >= -1] + b0, color=NARANJA, alpha=0.12, lw=0)
    ax.plot(kk2, m * kk2 + b0, '--', color=NARANJA, lw=2, label=f'Tendencia previa extendida ({m:+.2f} pp/año)'.replace('.', ','))
    ax.errorbar(d.k, d.b * 100, yerr=1.96 * d.se * 100, fmt='o', color=AZUL, ms=7, mec='white', elinewidth=2, capsize=0, label='Efecto estimado')
    ax.axhline(0, color='grey', lw=1); ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
    ax.set_xticks(range(-4, 10)); ax.set_xticklabels([str(i).replace('-', '−') for i in range(-4, 10)])
    ax.set_title(tit, loc='left', fontsize=14); ax.set_xlabel('k')
    ax.legend(frameon=False, loc='upper left', fontsize=11)
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
    y0, y1 = ax.get_ylim(); ax.set_ylim(y0, y1 + 0.25 * (y1 - y0))
    print(oc, round(m, 3))
axs[0].set_ylabel('Efecto (pp)')
fig.tight_layout(); fig.savefig(g + 'E_honestdid.png', dpi=150); plt.close(fig)

# --- B: meses trabajados (pedido 05/11) ---
grafico([(serie(c16, 'coefs_lab_corregido', 'sa_w', 'meses_todas'), 'Muestra completa', AZUL),
         (serie(c16, 'coefs_lab_corregido', 'sa_w_bal', 'meses_todas'), 'Balanceada (mismas madres los 11 años)', NARANJA)],
        1, 'Efecto en meses trabajados en el año', g + 'B1c_meses')

# --- Heterogeneidad: superficie de la UV (35) ---
grafico([(serie(c, 'coefs_sup_extra', 'sa_w_supc', 'tasa_matricula'), 'UV chicas (≤ 2,6 km²)', AZUL),
         (serie(c, 'coefs_sup_extra', 'sa_w_supg', 'tasa_matricula'), 'UV grandes (> 2,6 km²)', NARANJA)],
        100, 'Efecto en la tasa de matrícula (pp)', g + 'H1_sup_matricula')
grafico([(serie(c, 'coefs_sup_extra', 'sa_w_supc', 'empleo_formal'), 'UV chicas (≤ 2,6 km²)', AZUL),
         (serie(c, 'coefs_sup_extra', 'sa_w_supg', 'empleo_formal'), 'UV grandes (> 2,6 km²)', NARANJA)],
        100, 'Efecto en empleo formal (pp)', g + 'H2_sup_empleo')

# Heterogeneidad por superficie: matricula y empleo en una figura, leyenda comun abajo
fig, axs = plt.subplots(2, 1, figsize=(8.5, 7), sharex=True)
for ax, (oc, tit) in zip(axs, [('tasa_matricula', 'Matrícula (pp)'), ('empleo_formal', 'Empleo formal (pp)')]):
    for (mod, et, col), dx in zip([('sa_w_supc', 'UV chicas (≤ 2,6 km²)', AZUL), ('sa_w_supg', 'UV grandes (> 2,6 km²)', NARANJA)], [-0.15, 0.15]):
        d = serie(c, 'coefs_sup_extra', mod, oc)
        ax.errorbar(d.k + dx, d.b * 100, yerr=1.96 * d.se * 100, fmt='o', color=col, ms=7, mec='white', elinewidth=2, capsize=0, label=et)
    ax.axhline(0, color='grey', lw=1); ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
    ax.set_title(tit, loc='left', fontsize=14)
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
axs[1].set_xticks(range(-5, 10)); axs[1].set_xticklabels(['≤−5'] + [str(i).replace('-', '−') for i in range(-4, 10)])
axs[1].set_xlabel('Años desde la apertura del primer jardín (k)')
axs[1].legend(frameon=False, loc='upper center', bbox_to_anchor=(0.5, -0.25), ncol=2, fontsize=12)
fig.tight_layout(); fig.savefig(g + 'H_sup.png', dpi=150); plt.close(fig)
