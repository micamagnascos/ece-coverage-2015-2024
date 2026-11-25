# -*- coding: utf-8 -*-
"""Figura informe 4.3: UVs tratadas por cohorte (año del primer jardín), 2015-2024.

Input:  data/final/base_cobertura_cp.dta (tratamiento corregido, 21/10)
Output: output/figures/fig_cohortes.png y .pdf
Correr desde la raíz del repo.
"""

import matplotlib.pyplot as plt
import pandas as pd

b = pd.read_stata("data/final/base_cobertura_cp.dta")

# Una fila por UV; solo tratadas (g1 > 0)
u = b.drop_duplicates("t_id_uv_ca")
c = u[u["g1"] > 0]["g1"].astype(int).value_counts().sort_index()
print(c, c.sum())

fig, ax = plt.subplots(figsize=(7.5, 4))

ax.bar(c.index, c.values, width=0.7, color="#2a78d6")

# Valor sobre cada barra
for x, y in zip(c.index, c.values):
    ax.text(x, y + 1.5, str(y), ha="center", fontsize=9, color="#52514e")

ax.set_xticks(c.index)
ax.set_ylim(0, 85)
ax.set_xlabel("Año de apertura del primer jardín (cohorte)", fontsize=10, color="#52514e")
ax.set_ylabel("UV tratadas", fontsize=10, color="#52514e")
ax.tick_params(colors="#52514e", labelsize=9)
ax.tick_params(axis="y", length=0)
ax.grid(axis="y", color="#e6e5e1", lw=0.8)
ax.set_axisbelow(True)
ax.spines["top"].set_visible(False)
ax.spines["right"].set_visible(False)
ax.spines["left"].set_visible(False)
ax.spines["bottom"].set_color("#b5b4ae")

fig.tight_layout()
fig.savefig("output/figures/fig_cohortes.png", dpi=300, bbox_inches="tight")
fig.savefig("output/figures/fig_cohortes.pdf", bbox_inches="tight")
