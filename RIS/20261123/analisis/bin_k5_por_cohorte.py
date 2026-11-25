# Punto agrupado k <= -5: qué cohortes lo aportan y con qué brecha (datos crudos de tendencias, sin controles)
# brecha = (tratada - control) en cada año, menos la misma brecha en k = -1 de esa cohorte; promedio ponderado por observaciones
import pandas as pd
de = pd.read_csv('RIS/20261116/desc_todos_corregido.csv', low_memory=False)
dx = pd.read_csv('RIS/20261123/desc_extra_todo.csv', low_memory=False)

def tabla(t, num, den, esc, nombre):
    t = t.copy(); t['tasa'] = t[num] / t[den]
    ctrl = t[t.g1 == 0].set_index('anio').tasa
    t = t[t.g1 > 0].copy(); t['k'] = t.anio - t.g1
    t['gap'] = t.tasa - t.anio.map(ctrl)
    base = t[t.k == -1].set_index('g1').gap
    t['gr'] = (t.gap - t.g1.map(base)) * esc
    b = t[t.k <= -5]
    r = b.groupby('g1').apply(lambda x: pd.Series({'uv': x.n_uv.max(), 'w': x[den].sum(), 'brecha': (x.gr * x[den]).sum() / x[den].sum()}))
    r['peso_%'] = 100 * r.w / r.w.sum()
    tot = (r.brecha * r.w).sum() / r.w.sum()
    s = r.drop(2022)
    sin22 = (s.brecha * s.w).sum() / s.w.sum()
    print(f'\n{nombre}: crudo k<=-5 = {tot:.2f} | sin cohorte 2022 = {sin22:.2f}')
    print(r[['uv', 'peso_%', 'brecha']].round(2).T.to_string())

lab = de[de.archivo == 'tend_lab_corregido']
pe = de[de.archivo == 'tend_pe_corregido']
fe = de[de.archivo == 'tend_fert_corregido']
to = dx[(dx.archivo == 'tend_todas_extra') & (dx.grupo == 'todas')]
pl = dx[(dx.archivo == 'tend_todas_extra') & (dx.grupo == 'sinh5')]
tabla(lab, 'emp', 'n_mujeres', 100, 'Madres empleo (pp)')
tabla(lab, 'ing', 'n_mujeres', 1, 'Madres ingreso ($)')
tabla(pe, 'matr', 'n_ninos', 100, 'Matricula ninos (pp)')
tabla(fe, 'nac', 'n_mujeres', 100, 'Fertilidad tuvo_hijo (pp)')
tabla(to, 'emp', 'n_mujeres', 100, 'Todas empleo (pp)')
tabla(pl, 'emp', 'n_mujeres', 100, 'Placebo empleo (pp)')
tabla(pl, 'ing', 'n_mujeres', 1, 'Placebo ingreso ($)')
