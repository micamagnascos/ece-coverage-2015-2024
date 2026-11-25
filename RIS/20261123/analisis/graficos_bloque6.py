# Bloque 6: Callaway-Sant'Anna con control "todavia no tratadas" (32 B) vs Sun-Abraham principal (02, 03, 01)
# Supuesto de etiquetas: Tm# = k = -#, Tp# = k = #; k = -1 es la referencia (0)
exec(open('RIS/20261123/analisis/graficos_bloque2.py', encoding='utf-8').read().split("madres_e = serie")[0])
cs = pd.read_csv('RIS/20261123/coefs_cs_extra.csv')

def serie_cs(outcome):
    d = cs[(cs.outcome == outcome) & cs.termino.str.match(r'T[mp]\d')].copy()
    d['k'] = d.termino.str[2:].astype(int) * d.termino.str[1].map({'m': -1, 'p': 1})
    d = pd.concat([d, pd.DataFrame({'k': [-1], 'b': [0.0], 'se': [0.0]})])
    return d.sort_values('k')

def serie_sa(archivo, outcome):
    d = c16[(c16.archivo == archivo) & (c16.modelo == 'sa_w') & (c16.outcome == outcome) & (c16.k.between(-5, 6))]
    return d.sort_values('k')

def grafico_cs(sa, cs_d, escala, ylab, salida, titulo):
    fig, ax = plt.subplots(figsize=(8.5, 4.8))
    for (d, etiqueta, color), dx in zip([(sa, 'Sun y Abraham, control = nunca tratadas (principal)', AZUL),
                                         (cs_d, 'Callaway y Sant’Anna, control = todavía no tratadas (32)', NARANJA)], [-0.15, 0.15]):
        ax.errorbar(d.k + dx, d.b * escala, yerr=1.96 * d.se * escala, fmt='o', color=color, ms=7, mec='white', elinewidth=2, capsize=0, label=etiqueta)
    ax.axhline(0, color='grey', lw=1); ax.axvline(-0.5, color='grey', lw=0.8, ls='--')
    ax.set_xticks(range(-6, 7)); ax.set_xticklabels([str(i).replace('-', '−') for i in range(-6, 7)])
    ax.set_xlabel('Años desde la apertura del primer jardín (k)  [SA: −5 = ≤−5]')
    ax.set_ylabel(ylab); ax.set_title(titulo, fontsize=12, loc='left')
    ax.grid(axis='y', color='#e5e5e5'); ax.set_axisbelow(True); ax.spines[['top', 'right']].set_visible(False)
    ax.legend(frameon=False, loc='upper left', fontsize=9.5)
    fig.tight_layout(); fig.savefig(salida + '.png', dpi=150); fig.savefig(salida + '.pdf'); plt.close(fig)

grafico_cs(serie_sa('coefs_pe_corregido', 'tasa_matricula'), serie_cs('tasa_matricula'), 100, 'Efecto en la tasa de matrícula (pp)', g + 'cs_matricula', 'Matrícula: Sun y Abraham vs. Callaway y Sant’Anna (03 y 32)')
grafico_cs(serie_sa('coefs_lab_corregido', 'empleo_formal'), serie_cs('empleo_formal'), 100, 'Efecto en empleo formal (pp)', g + 'cs_empleo', 'Empleo: Sun y Abraham vs. Callaway y Sant’Anna (02 y 32)')
grafico_cs(serie_sa('coefs_lab_corregido', 'ingreso_real'), serie_cs('ingreso_real'), 1 / 1000, 'Efecto en ingreso con ceros (miles de $)', g + 'cs_ingreso', 'Ingreso: Sun y Abraham vs. Callaway y Sant’Anna (02 y 32)')
grafico_cs(serie_sa('coefs_fert_corregido', 'tuvo_hijo'), serie_cs('tuvo_hijo'), 100, 'Efecto en tuvo un hijo ese año (pp)', g + 'cs_fertilidad', 'Fertilidad: Sun y Abraham vs. Callaway y Sant’Anna (01 y 32)')
