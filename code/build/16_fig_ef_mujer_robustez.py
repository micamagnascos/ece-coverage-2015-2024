# -*- coding: utf-8 -*-
"""Figura de robustez: nivel UV vs efectos fijos de mujer (02/12/2026).
Paneles: empleo e ingreso, muestra completa y balanceada. Incluye k <= -5.
Input:  RIS/20261116/coefs_todos_corregido.csv
Output: entregas/entrega_AFG/ef_mujer_panel.png y .pdf
Correr desde la raíz del repo.
"""
import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, NARANJO, GRIS = "#2a78d6", "#e8692e", "#8a8a8a"
KS = list(range(-5, 10))
plt.rcParams.update({"font.family": "serif", "font.size": 11,
                     "axes.spines.top": False, "axes.spines.right": False})
d = pd.read_csv("RIS/20261116/coefs_todos_corregido.csv")


def serie(archivo, modelo, outcome, escala):
    s = d[(d.archivo == archivo) & (d.modelo == modelo) & (d.outcome == outcome) & d.k.isin(KS)].sort_values("k")
    assert len(s) == len(KS), (archivo, modelo, outcome, len(s))
    return s.k.to_numpy(), s.b.to_numpy() * escala, s.se.to_numpy() * escala


def coma(x, pos):
    return f"{x:.10g}".replace(".", ",").replace("-", "−")


def panel(ax, uv, indm, titulo, xlabel):
    for (k, b, se), color, m, lab, dx in [(uv, AZUL, "o", "Nivel unidad vecinal", -0.12),
                                          (indm, NARANJO, "s", "Efectos fijos de mujer", 0.12)]:
        ax.vlines(k + dx, b - 1.96 * se, b + 1.96 * se, color=color, lw=2)
        ax.plot(k + dx, b, m, color=color, mec="white", mew=1, ms=7, ls="none", label=lab)
    ax.axhline(0, color=GRIS, lw=1)
    ax.axvline(-0.5, color=GRIS, lw=1, ls="--")
    ax.set_xticks(KS)
    ax.set_xticklabels(["≤−5"] + [coma(i, 0) for i in KS[1:]])
    ax.yaxis.set_major_formatter(FuncFormatter(coma))
    ax.grid(axis="y", color="#e6e6e6", lw=0.8)
    ax.set_axisbelow(True)
    ax.set_title(titulo, loc="left", fontsize=12)
    if xlabel:
        ax.set_xlabel("Años desde la apertura del primer jardín (k)")


LAB, ILAB = "coefs_lab_corregido", "coefs_indm_lab_corregido"
fig, axs = plt.subplots(2, 2, figsize=(11, 7))
panel(axs[0, 0], serie(LAB, "sa_w", "empleo_formal", 100), serie(ILAB, "sa_indm", "empleo_formal", 100),
      "A. Empleo formal (pp), muestra completa", False)
panel(axs[0, 1], serie(LAB, "sa_w", "ingreso_real", 1 / 1000), serie(ILAB, "sa_indm", "ingreso_real", 1 / 1000),
      "B. Ingreso con ceros (miles $/mes), muestra completa", False)
panel(axs[1, 0], serie(LAB, "sa_w_bal", "empleo_formal", 100), serie(ILAB, "sa_indm_bal", "empleo_formal", 100),
      "C. Empleo formal (pp), balanceada", True)
panel(axs[1, 1], serie(LAB, "sa_w_bal", "ingreso_real", 1 / 1000), serie(ILAB, "sa_indm_bal", "ingreso_real", 1 / 1000),
      "D. Ingreso con ceros (miles $/mes), balanceada", True)
h, l = axs[0, 0].get_legend_handles_labels()
fig.legend(h, l, loc="upper center", ncol=2, frameon=False, bbox_to_anchor=(0.5, 1.0))
fig.tight_layout(rect=(0, 0, 1, 0.95))
fig.savefig("entregas/entrega_AFG/ef_mujer_panel.png", dpi=200, bbox_inches="tight")
fig.savefig("entregas/entrega_AFG/ef_mujer_panel.pdf", bbox_inches="tight")
print("ok")
