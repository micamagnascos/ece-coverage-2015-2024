# Promedios post de Sun y Abraham con el criterio de la tabla principal (16/11):
# promedio de k = 0..9 ponderado por observaciones tratadas en cada k; ee con la V completa.
import numpy as np, pandas as pd
from scipy.stats import chi2

def modelo(coefs, V, archivo, modelo, outcome):
    d = coefs[(coefs.archivo == archivo) & (coefs.modelo == modelo) & (coefs.outcome == outcome)].sort_values('k')
    s = d[d.k != -1].se.values
    for n, g in V.groupby('nombre', sort=False):
        M = g.drop(columns=['nombre', 'fila']).values.astype(float)
        M = M[:, ~np.all(np.isnan(M), axis=0)]
        if M.shape[0] == len(s) and np.allclose(np.sqrt(np.diag(M)), s, rtol=1e-3):
            return d.reset_index(drop=True), M
    raise ValueError('sin V')

def pesos_k(tend, n):
    # tend: filas anio x g1 con columna n (observaciones); devuelve obs tratadas por k
    t = tend[tend.g1 > 0].copy()
    t['k'] = t.anio - t.g1
    return t.groupby('k')[n].sum()

def promedio(d, M, w_k, k0=0, k1=9):
    dd = d[d.k != -1].reset_index(drop=True)
    w = np.array([w_k.get(k, 0) if k0 <= k <= k1 else 0 for k in dd.k], float)
    w = w / w.sum()
    return w @ dd.b.values, np.sqrt(w @ M @ w)

def pre_test(d, M):
    dd = d[d.k != -1].reset_index(drop=True)
    i = np.where(dd.k.values <= -2)[0]
    b = dd.b.values[i]
    return chi2.sf(b @ np.linalg.solve(M[np.ix_(i, i)], b), len(i))
