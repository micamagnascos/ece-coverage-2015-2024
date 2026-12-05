# -*- coding: utf-8 -*-
"""Empleo formal: madres (principal, 16/11) vs todas las mujeres 18-35 en 2014 (01/12). Incluye k <= -5.
Output: entregas/entrega_AFG/todas_vs_madres_empleo.png y .pdf. Correr desde la raíz del repo."""
import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, NARANJO, GRIS = "#2a78d6", "#e8692e", "#8a8a8a"
KS = list(range(-5, 10))
plt.rcParams.update({"font.family": "serif", "font.size": 11,
                     "axes.spines.top": False, "axes.spines.right": False})
m = pd.read_csv("RIS/20261116/coefs_todos_corregido.csv")
m = m[(m.archivo == "coefs_lab_corregido") & (m.modelo == "sa_w") & (m.outcome == "empleo_formal")]
t = pd.read_csv("RIS/20261201/coefs_todas_1835.csv")
t = t[(t.modelo == "sa_w_todas") & (t.outcome == "empleo_formal")]
coma = lambda x, pos=0: f"{x:.10g}".replace(".", ",").replace("-", "−")

fig, ax = plt.subplots(figsize=(8, 4.6))
for s, color, mk, lab, dx in [(m, AZUL, "o", "Madres (principal)", -0.12),
                              (t, NARANJO, "s", "Todas las mujeres de 18 a 35 años en 2014", 0.12)]:
    s = s[s.k.isin(KS)].sort_values("k")
    assert len(s) == len(KS)
    b, se = s.b * 100, s.se * 100
    ax.vlines(s.k + dx, b - 1.96 * se, b + 1.96 * se, color=color, lw=2)
    ax.plot(s.k + dx, b, mk, color=color, mec="white", mew=1, ms=7, ls="none", label=lab)
ax.axhline(0, color=GRIS, lw=1); ax.axvline(-0.5, color=GRIS, lw=1, ls="--")
ax.set_xticks(KS); ax.set_xticklabels(["≤−5"] + [coma(i) for i in KS[1:]])
ax.yaxis.set_major_formatter(FuncFormatter(coma))
ax.grid(axis="y", color="#e6e6e6", lw=0.8); ax.set_axisbelow(True)
ax.set_xlabel("Años desde la apertura del primer jardín (k)")
ax.set_ylabel("Efecto en empleo formal (pp)")
fig.legend(*ax.get_legend_handles_labels(), loc="upper center", ncol=2, frameon=False, bbox_to_anchor=(0.5, 1.0))
fig.tight_layout(rect=(0, 0, 1, 0.93))
fig.savefig("entregas/entrega_AFG/todas_vs_madres_empleo.png", dpi=200, bbox_inches="tight")
fig.savefig("entregas/entrega_AFG/todas_vs_madres_empleo.pdf", bbox_inches="tight")
print(m[m.k.isin([-5,0,5,7,9])][["k","b"]].assign(b=lambda d:d.b*100).round(2).to_string(), t[t.k.isin([-5,0,5,7,9])][["k","b"]].assign(b=lambda d:d.b*100).round(2).to_string())
