# -*- coding: utf-8 -*-
"""Robustez de grupo de control, panel CS (02/12/2026).
A-C. Matrícula, empleo, ingreso: principal (16/11) vs Callaway y Sant'Anna (23/11, do-file 32 B), k = -6 a 6.
Output: entregas/entrega_AFG/cs_panel.png y .pdf. Correr desde la raíz del repo."""
import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.lines import Line2D
from matplotlib.ticker import FuncFormatter

AZUL, NARANJO, VERDE, GRIS = "#2a78d6", "#e8692e", "#2a9d6e", "#8a8a8a"
plt.rcParams.update({"font.family": "serif", "font.size": 11,
                     "axes.spines.top": False, "axes.spines.right": False})
c16 = pd.read_csv("RIS/20261116/coefs_todos_corregido.csv")
cs = pd.read_csv("RIS/20261123/coefs_cs_extra.csv")
st = pd.read_csv("RIS/20261110/coefs_ctrl_stock.csv")
coma = lambda x, pos=0: f"{x:.10g}".replace(".", ",").replace("-", "−")


def sa(archivo, outcome, kmax):
    d = c16[(c16.archivo == archivo) & (c16.modelo == "sa_w") & (c16.outcome == outcome) & c16.k.between(-5, kmax)]
    assert len(d) == kmax + 6
    return d.sort_values("k")


def csd(outcome):
    d = cs[(cs.outcome == outcome) & cs.termino.str.match(r"T[mp]\d")].copy()
    d["k"] = d.termino.str[2:].astype(int) * d.termino.str[1].map({"m": -1, "p": 1})
    d = pd.concat([d, pd.DataFrame({"k": [-1], "b": [0.0], "se": [0.0]})])
    assert len(d) == 13
    return d.sort_values("k")


def panel(ax, s1, s2, color2, mk2, escala, ks, binlab, titulo, ylab, xlabel):
    for d, color, mk, dx in [(s1, AZUL, "o", -0.15), (s2, color2, mk2, 0.15)]:
        b, se = d.b * escala, d.se * escala
        ax.vlines(d.k + dx, b - 1.96 * se, b + 1.96 * se, color=color, lw=2)
        ax.plot(d.k + dx, b, mk, color=color, mec="white", mew=1, ms=6.5, ls="none")
    ax.axhline(0, color=GRIS, lw=1); ax.axvline(-0.5, color=GRIS, lw=1, ls="--")
    ax.set_xticks(ks)
    ax.set_xticklabels([("≤−5" if (binlab and k == -5) else coma(k)) for k in ks])
    ax.yaxis.set_major_formatter(FuncFormatter(coma))
    ax.grid(axis="y", color="#e6e6e6", lw=0.8); ax.set_axisbelow(True)
    ax.set_title(titulo, loc="left", fontsize=11.5); ax.set_ylabel(ylab)
    if xlabel:
        ax.set_xlabel("Años desde la apertura del primer jardín (k)")


fig, axs = plt.subplots(1, 3, figsize=(15, 4.6))
ks = list(range(-6, 7))
panel(axs[0], sa("coefs_pe_corregido", "tasa_matricula", 6), csd("tasa_matricula"), NARANJO, "s", 100, ks, False, "A. Matrícula", "pp", True)
panel(axs[1], sa("coefs_lab_corregido", "empleo_formal", 6), csd("empleo_formal"), NARANJO, "s", 100, ks, False, "B. Empleo formal", "pp", True)
panel(axs[2], sa("coefs_lab_corregido", "ingreso_real", 6), csd("ingreso_real"), NARANJO, "s", 1 / 1000, ks, False, "C. Ingreso con ceros", "miles $/mes", True)
h = [Line2D([], [], marker="o", color=AZUL, ls="none", ms=7), Line2D([], [], marker="s", color=NARANJO, ls="none", ms=7)]
fig.legend(h, ["Sun y Abraham (principal, control UV nunca tratadas)", "Callaway y Sant'Anna (control UV que todavía no reciben jardín)"],
           loc="upper center", ncol=2, frameon=False, bbox_to_anchor=(0.5, 1.03), fontsize=11)
fig.tight_layout(rect=(0, 0, 1, 0.9))
fig.savefig("entregas/entrega_AFG/cs_panel.png", dpi=200, bbox_inches="tight")
fig.savefig("entregas/entrega_AFG/cs_panel.pdf", bbox_inches="tight")
print("ok")
