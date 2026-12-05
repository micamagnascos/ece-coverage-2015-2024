# Tabla anexo: madres segun si trabajaban en 2014 (29). Promedios k=0..9 ponderados por obs tratadas en cada k.
import numpy as np, pandas as pd
from scipy.stats import chi2
c = pd.read_csv('RIS/20261201/coefs_trab14_meses.csv')
desc = pd.read_csv('RIS/20261123/desc_extra_todo.csv')
desc = desc[(desc.archivo == 'desc_trab14_extra') & (desc.g1 > 0)]
for grupo, t14 in [('tr14', 1), ('notr14', 0)]:
    t = desc[desc.trab14 == t14].groupby(['g1', 'anio']).n_mujeres.sum().reset_index()
    t['k'] = t.anio - t.g1
    w_k = t.groupby('k').n_mujeres.sum()
    for out, esc in [('empleo_formal', 100), ('ingreso_real', 1/1000), ('meses_todas', 1)]:
        d = c[(c.modelo == 'sa_w_' + grupo) & (c.outcome == out)].sort_values('k')
        dd = d[d.k != -1].reset_index(drop=True)
        try:
            M = pd.read_csv(f'RIS/20261201/v_{grupo}_{out}.csv').values.astype(float)
        except FileNotFoundError:
            M = None
        res = []
        for k0, k1 in [(0, 9), (0, 4), (5, 9)]:
            w = np.array([w_k.get(k, 0) if k0 <= k <= k1 else 0 for k in dd.k], float); w = w / w.sum()
            se = np.sqrt(w @ M @ w) * esc if M is not None else np.nan
            res += [w @ dd.b.values * esc, se]
        if M is not None:
            i = np.where((dd.k.values >= -4) & (dd.k.values <= -2))[0]; b = dd.b.values[i]
            p_pre = chi2.sf(b @ np.linalg.solve(M[np.ix_(i, i)], b), len(i))
        else:
            p_pre = np.nan
        from scipy.stats import norm
        p = 2 * norm.sf(abs(res[0] / res[1])) if M is not None else np.nan
        r = d[d.k == -1].iloc[0]
        print(f'{grupo:7s} {out:14s} ctr={r.media_ctr*esc:8.2f} prom={res[0]:7.2f} ({res[1]:.2f}) p={p:.3f} 0-4={res[2]:6.2f} 5-9={res[4]:6.2f} pre={p_pre:.2f} N={int(r.N)} uv={int(r.n_uv)}')
