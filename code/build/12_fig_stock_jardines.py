# -*- coding: utf-8 -*-
"""Figura informe 4.1: stock de jardines públicos por año, JUNJI e Integra, 2014-2024.

Input:  data/final/base_cobertura_cp.dta (tratamiento corregido, 21/10)
Output: output/figures/fig_stock_jardines.png y .pdf
Correr desde la raíz del repo.
"""

import matplotlib.pyplot as plt
import pandas as pd

b = pd.read_stata("data/final/base_cobertura_cp.dta")

# Stock nacional por año (suma de las UVs). n_junji cuenta jardines (no programas)
s = b.groupby("anio")[["n_junji", "n_integra"]].sum()
s.index = s.index.astype(int)
print(s)

anios = s.index
fmt = lambda v: f"{v:,.0f}".replace(",", ".")

fig, ax = plt.subplots(figsize=(7.5, 4.4))

ax.plot(anios, s["n_junji"], color="#2a78d6", lw=2, marker="o", ms=5, label="JUNJI (incluye VTF)")
ax.plot(anios, s["n_integra"], color="#eb6834", lw=2, marker="s", ms=5, label="Integra")

# Valor 2014 y 2024 de cada línea, más el aumento
ax.text(2014, s.loc[2014, "n_junji"] - 230, fmt(s.loc[2014, "n_junji"]), ha="center", fontsize=9, color="#52514e")
ax.text(2014, s.loc[2014, "n_integra"] - 230, fmt(s.loc[2014, "n_integra"]), ha="center", fontsize=9, color="#52514e")
ax.text(2024.3, s.loc[2024, "n_junji"], f"JUNJI  {fmt(s.loc[2024, 'n_junji'])}\n(+{fmt(s.loc[2024, 'n_junji'] - s.loc[2014, 'n_junji'])}, +{(s.loc[2024, 'n_junji'] / s.loc[2014, 'n_junji'] - 1) * 100:.0f}%)", va="center", fontsize=9, color="#0b0b0b")
ax.text(2024.3, s.loc[2024, "n_integra"], f"Integra  {fmt(s.loc[2024, 'n_integra'])}\n(+{fmt(s.loc[2024, 'n_integra'] - s.loc[2014, 'n_integra'])}, +{(s.loc[2024, 'n_integra'] / s.loc[2014, 'n_integra'] - 1) * 100:.0f}%)", va="center", fontsize=9, color="#0b0b0b")

ax.set_xlim(2013.5, 2026.6)
ax.set_ylim(0, 3700)
ax.set_xticks(range(2014, 2025))
ax.yaxis.set_major_formatter(plt.FuncFormatter(lambda v, p: fmt(v)))
ax.set_ylabel("Número de jardines", fontsize=10, color="#52514e")
ax.tick_params(colors="#52514e", labelsize=9)
ax.tick_params(axis="y", length=0)
ax.grid(axis="y", color="#e6e5e1", lw=0.8)
ax.set_axisbelow(True)
ax.spines["top"].set_visible(False)
ax.spines["right"].set_visible(False)
ax.spines["left"].set_visible(False)
ax.spines["bottom"].set_color("#b5b4ae")
ax.legend(loc="upper left", frameon=False, fontsize=9)

fig.tight_layout()
fig.savefig("output/figures/fig_stock_jardines.png", dpi=300, bbox_inches="tight")
fig.savefig("output/figures/fig_stock_jardines.pdf", bbox_inches="tight")
