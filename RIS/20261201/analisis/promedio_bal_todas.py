# Promedio k = 0..9 de todas balanceada (28 nuevo), con pesos del 23/11 (tend_todas_extra, grupo todas) y V nueva
import numpy as np, pandas as pd
c = pd.read_csv('RIS/20261201/coefs_todas_1835.csv')
t = pd.read_csv('RIS/20261123/desc_extra_todo.csv', low_memory=False)
t = t[(t.archivo == 'tend_todas_extra') & (t.grupo == 'todas') & (t.g1 > 0)].copy()
t['k'] = t.anio - t.g1
w_k = t.groupby('k').n_mujeres.sum()

def prom(outcome, vfile, pesos):
    d = c[(c.modelo == 'sa_w_bal_todas') & (c.outcome == outcome) & (c.k != -1)].sort_values('k').reset_index(drop=True)
    M = pd.read_csv('RIS/20261201/' + vfile).values.astype(float)
    w = np.array([pesos(k) if 0 <= k <= 9 else 0 for k in d.k], float)
    w = w / w.sum()
    return w @ d.b.values, np.sqrt(w @ M @ w)

for o, v, esc in [('empleo_formal', 'v_bal_todas_empleo_formal.csv', 100), ('ingreso_real', 'v_bal_todas_ingreso_real.csv', 1)]:
    b1, s1 = prom(o, v, lambda k: w_k.get(k, 0))
    b2, s2 = prom(o, v, lambda k: 1)
    print(f'{o}: pesos 23/11 {b1*esc:.3f} ({s1*esc:.3f}) | simple {b2*esc:.3f} ({s2*esc:.3f})')
