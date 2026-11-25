# -*- coding: utf-8 -*-
"""Gráficos de estudio de eventos del informe intermedio RIS (20/11/2026).

Regenera desde los coeficientes extraídos los 8 gráficos que usa
entregas/main-2.tex, con:
  - solo k = -4 a 9 (no se muestra el término agrupado k <= -5),
  - coma decimal en los ejes,
  - leyenda arriba, fuera del área del gráfico.

Input:  RIS/20261116/coefs_todos_corregido.csv  (extracción final 16/11)
        RIS/20261110/coefs_lab_todas.csv        (todas las mujeres v60 18-49)
Output: output/figures/informe_ris/<mismo nombre que en el .tex>.png y .pdf
Correr desde la raíz del repo con /opt/anaconda3/bin/python3.
"""

import os

import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

OUT = "output/figures/informe_ris"
os.makedirs(OUT, exist_ok=True)

AZUL = "#2a78d6"
NARANJO = "#e8692e"
GRIS = "#8a8a8a"
KS = list(range(-4, 10))
XLAB = "Años desde la apertura del primer jardín (k)"

plt.rcParams.update({
    "font.family": "serif",
    "font.size": 11,
    "axes.spines.top": False,
    "axes.spines.right": False,
})

d = pd.read_csv("RIS/20261116/coefs_todos_corregido.csv")
todas = pd.read_csv("RIS/20261110/coefs_lab_todas.csv")


def serie(df, archivo, modelo, outcome, escala):
    """Coeficientes de k=-4 a 9 de un modelo, multiplicados por escala."""
    s = df
    if archivo is not None:
        s = s[s["archivo"] == archivo]
    s = s[(s["modelo"] == modelo) & (s["outcome"] == outcome) & (s["k"].isin(KS))]
    s = s.sort_values("k")
    assert len(s) == len(KS), (archivo, modelo, outcome, len(s))
    return s["k"].to_numpy(), s["b"].to_numpy() * escala, s["se"].to_numpy() * escala


def coma(x, pos):
    """Etiqueta de eje con coma decimal y signo menos tipográfico."""
    txt = f"{x:.10g}".replace(".", ",")
    return txt.replace("-", "−")


def panel(ax, series, ylabel=None, titulo=None, xlabel=True):
    """Dibuja una o dos series (lista de (k, b, se, color, marcador, etiqueta))."""
    n = len(series)
    desp = [0.0] if n == 1 else [-0.12, 0.12]
    for (k, b, se, color, marker, label), dx in zip(series, desp):
        x = k + dx
        ax.vlines(x, b - 1.96 * se, b + 1.96 * se, color=color, lw=2)
        ax.plot(x, b, marker, color=color, mec="white", mew=1, ms=7,
                ls="none", label=label)
    ax.axhline(0, color=GRIS, lw=1)
    ax.axvline(-0.5, color=GRIS, lw=1, ls="--")
    ax.set_xticks(KS)
    ax.xaxis.set_major_formatter(FuncFormatter(coma))
    ax.yaxis.set_major_formatter(FuncFormatter(coma))
    ax.grid(axis="y", color="#e6e6e6", lw=0.8)
    ax.set_axisbelow(True)
    if xlabel:
        ax.set_xlabel(XLAB)
    if ylabel:
        ax.set_ylabel(ylabel)
    if titulo:
        ax.set_title(titulo, loc="left", fontsize=12)


def leyenda_arriba(fig, ax):
    h, l = ax.get_legend_handles_labels()
    fig.legend(h, l, loc="upper center", ncol=2, frameon=False,
               bbox_to_anchor=(0.5, 1.0))


def guardar(fig, nombre):
    fig.savefig(f"{OUT}/{nombre}.png", dpi=200, bbox_inches="tight")
    fig.savefig(f"{OUT}/{nombre}.pdf", bbox_inches="tight")
    plt.close(fig)
    print("ok", nombre)


LAB = "coefs_lab_corregido"
FERT = "coefs_fert_corregido"
ILAB = "coefs_indm_lab_corregido"
IFERT = "coefs_indm_fert_corregido"

# 1. Matrícula (una serie)
k, b, se = serie(d, "coefs_pe_corregido", "sa_w", "tasa_matricula", 100)
fig, ax = plt.subplots(figsize=(7, 4))
panel(ax, [(k, b, se, AZUL, "o", None)], "Efecto en la tasa de matrícula (pp)")
guardar(fig, "pe_matricula")

# 2-4. Laborales: muestra completa vs madres balanceadas
k, b, se = serie(d, LAB, "sa_w", "empleo_formal", 100)
k2, b2, se2 = serie(d, LAB, "sa_w_bal", "empleo_formal", 100)
fig, ax = plt.subplots(figsize=(7, 4.3))
panel(ax, [(k, b, se, AZUL, "o", "Muestra completa"),
           (k2, b2, se2, NARANJO, "s", "Madres balanceadas (11 años)")],
      "Efecto en empleo formal (pp)")
leyenda_arriba(fig, ax)
fig.subplots_adjust(top=0.88)
guardar(fig, "lab_empleo_ambas")

k, b, se = serie(d, LAB, "sa_w", "meses_todas", 1)
k2, b2, se2 = serie(d, LAB, "sa_w_bal", "meses_todas", 1)
fig, ax = plt.subplots(figsize=(7, 4.3))
panel(ax, [(k, b, se, AZUL, "o", "Muestra completa"),
           (k2, b2, se2, NARANJO, "s", "Madres balanceadas (11 años)")],
      "Efecto en meses trabajados al año")
leyenda_arriba(fig, ax)
fig.subplots_adjust(top=0.88)
guardar(fig, "lab_meses_todas_ambas")

k, b, se = serie(d, LAB, "sa_w", "ingreso_real", 1 / 1000)
k2, b2, se2 = serie(d, LAB, "sa_w_bal", "ingreso_real", 1 / 1000)
fig, ax = plt.subplots(figsize=(7, 4.3))
panel(ax, [(k, b, se, AZUL, "o", "Muestra completa"),
           (k2, b2, se2, NARANJO, "s", "Madres balanceadas (11 años)")],
      "Efecto en ingreso mensual (miles de $)")
leyenda_arriba(fig, ax)
fig.subplots_adjust(top=0.88)
guardar(fig, "lab_ingreso_real_ambas")

# 5. Fertilidad: muestra completa vs mujeres balanceadas (sin k<=-5)
k, b, se = serie(d, FERT, "sa_w", "tuvo_hijo", 100)
k2, b2, se2 = serie(d, FERT, "sa_w_bal", "tuvo_hijo", 100)
fig, ax = plt.subplots(figsize=(7, 4.3))
panel(ax, [(k, b, se, AZUL, "o", "Muestra completa"),
           (k2, b2, se2, NARANJO, "s", "Mujeres balanceadas (11 años)")],
      "Efecto en probabilidad de tener un hijo (pp)")
leyenda_arriba(fig, ax)
fig.subplots_adjust(top=0.88)
guardar(fig, "fert_tuvo_hijo_anexo")

# 6. Nivel UV vs efectos fijos de mujer (4 paneles)
fig, axs = plt.subplots(2, 2, figsize=(10, 6.6))
k, b, se = serie(d, LAB, "sa_w", "empleo_formal", 100)
k2, b2, se2 = serie(d, ILAB, "sa_indm", "empleo_formal", 100)
panel(axs[0, 0], [(k, b, se, AZUL, "o", "Nivel unidad vecinal (principal)"),
                  (k2, b2, se2, NARANJO, "s", "Efectos fijos de mujer")],
      titulo="A. Empleo formal (pp)", xlabel=False)
k, b, se = serie(d, LAB, "sa_w", "ingreso_real", 1 / 1000)
k2, b2, se2 = serie(d, ILAB, "sa_indm", "ingreso_real", 1 / 1000)
panel(axs[0, 1], [(k, b, se, AZUL, "o", None), (k2, b2, se2, NARANJO, "s", None)],
      titulo="B. Ingreso con ceros (miles $/mes)", xlabel=False)
k, b, se = serie(d, LAB, "sa_w", "meses_todas", 1)
k2, b2, se2 = serie(d, ILAB, "sa_indm", "meses_todas", 1)
panel(axs[1, 0], [(k, b, se, AZUL, "o", None), (k2, b2, se2, NARANJO, "s", None)],
      titulo="C. Meses trabajados (meses/año)")
k, b, se = serie(d, FERT, "sa_w", "tuvo_hijo", 100)
k2, b2, se2 = serie(d, IFERT, "sa_indm", "tuvo_hijo", 100)
panel(axs[1, 1], [(k, b, se, AZUL, "o", None), (k2, b2, se2, NARANJO, "s", None)],
      titulo="D. Tuvo un hijo ese año (pp)")
leyenda_arriba(fig, axs[0, 0])
fig.tight_layout(rect=(0, 0, 1, 0.95))
guardar(fig, "indm_4_resultados_v2")

# 7. Madres vs todas las mujeres v60 de 18 a 49 años
k, b, se = serie(d, LAB, "sa_w", "empleo_formal", 100)
k2, b2, se2 = serie(todas, None, "sa_w", "empleo_formal", 100)
fig, ax = plt.subplots(figsize=(7, 4.3))
panel(ax, [(k, b, se, AZUL, "o", "Madres v60 (principal)"),
           (k2, b2, se2, NARANJO, "s", "Todas las mujeres v60 de 18 a 49 años")],
      "Efecto en empleo formal (pp)")
leyenda_arriba(fig, ax)
fig.subplots_adjust(top=0.88)
guardar(fig, "todas_mujeres_empleo_informe")

# 8. Hijos menores de 5 por madre (una serie)
k, b, se = serie(d, LAB, "sa_w", "n_hijos_menor5", 1)
fig, ax = plt.subplots(figsize=(7, 4))
panel(ax, [(k, b, se, AZUL, "o", None)], "Efecto en hijos menores de 5 por madre")
guardar(fig, "lab_n_hijos_menor5")
