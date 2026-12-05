# Bloque 3: madres segun si trabajaban en 2014 (29)
import sys
sys.argv = ['x']
exec(open('RIS/20261123/analisis/graficos_bloque2.py', encoding='utf-8').read().split("madres_e = serie")[0])
madres_e = serie(c16, 'coefs_lab_corregido', 'sa_w', 'empleo_formal')
grafico([(madres_e, 'Todas las madres (02)', AZUL),
         (serie(c, 'coefs_trab14_extra', 'sa_w_tr14', 'empleo_formal'), 'Trabajaban en 2014', NARANJA),
         (serie(c, 'coefs_trab14_extra', 'sa_w_notr14', 'empleo_formal'), 'No trabajaban en 2014', AQUA)],
        100, 'Efecto en empleo formal (pp)', g + 'trab14_empleo', 'Empleo según si trabajaban en 2014 (29)')
grafico([(serie(c, 'coefs_trab14_extra', 'sa_w_tr14', 'ingreso_real'), 'Trabajaban en 2014: EF de UV', NARANJA),
         (serie(c, 'coefs_trab14_extra', 'sa_indm_tr14', 'ingreso_real'), 'Trabajaban en 2014: EF de mujer (UV fija)', AZUL)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'trab14_ingreso', 'Ingreso con ceros de las madres que trabajaban en 2014 (29)')

# Niveles crudos de empleo por año: tratadas vs control, en cada grupo de 2014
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
            ax.annotate(f'{yy:.0f}%', (xx, yy), textcoords='offset points', xytext=(0, 9), ha='center', fontsize=9, color='#444')
    ax.set_title(titulo, fontsize=11)
    ax.set_xticks(range(2014, 2025, 2)); ax.set_ylim(0, 108)
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
    ax.set_xlabel('Año')
axs[0].set_ylabel('% con empleo formal (datos crudos)')
fig.suptitle('Empleo de las madres de 2014 por grupo, tratadas y control (datos crudos, 29)', fontsize=12, x=0.01, ha='left')
axs[0].legend(frameon=False, loc='lower left')
fig.tight_layout(); fig.savefig(g + 'trab14_niveles.png', dpi=150); fig.savefig(g + 'trab14_niveles.pdf'); plt.close(fig)

# Solo las que no trabajaban en 2014
grafico([(serie(c, 'coefs_trab14_extra', 'sa_w_notr14', 'empleo_formal'), '', AQUA)],
        100, 'Efecto en empleo formal (pp), no trabajaban en 2014', g + 'notr14_empleo', 'Empleo de las madres que no trabajaban en 2014 (29)')
# Ingreso con ceros: trabajaban en 2014 vs trabajaban los 12 meses de 2014 (EF de UV)
grafico([(serie(c, 'coefs_trab14_extra', 'sa_w_tr14', 'ingreso_real'), 'Trabajaban en 2014', NARANJA),
         (serie(c, 'coefs_trab14_extra', 'sa_w_tr14m12', 'ingreso_real'), 'Trabajaban los 12 meses de 2014', AZUL)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'trab14m12_ingreso', 'Ingreso con ceros: trabajaban en 2014 vs. los 12 meses (29)')
