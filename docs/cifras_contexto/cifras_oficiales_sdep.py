# Cifras oficiales de la Subsecretaría de Educación Parvularia (SdEP), 2012-2024
# Datos transcritos a mano desde los Informes de Caracterización de la Educación Parvularia:
#   - SdEP 2018: Tablas 18 (matrícula por subnivel 2012-2018) y 19 (cobertura por subnivel 2012-2018)
#   - SdEP 2024 (docs/literature/informe-de-caracterizacion_2024-1.pdf): Tablas 8, 10, 18
# Correr desde la raíz del repo: python3 docs/cifras_contexto/cifras_oficiales_sdep.py
import os
import pandas as pd
import matplotlib.pyplot as plt

out = "docs/cifras_contexto"
fig_dir = os.path.join(out, "fig")
C1, C2, C3, C4 = "#2f5aa8", "#c0702a", "#3f9a72", "#8a6bc4"   # paleta validada (dataviz)
INK, MUTED, GRID = "#222222", "#666666", "#e3e3e3"
plt.rcParams.update({"font.family": "Helvetica", "font.size": 10,
                     "axes.edgecolor": MUTED, "xtick.color": MUTED, "ytick.color": MUTED})
anios = list(range(2012, 2025))


def estilo(ax):
    ax.spines[["top", "right"]].set_visible(False)
    ax.grid(axis="y", color=GRID, linestyle="--", linewidth=0.8)
    ax.set_axisbelow(True)
    ax.axvline(2018.5, color=MUTED, lw=0.8, ls=":")


# matrícula por subnivel: 2012-2018 (SdEP 2018, T18) + 2019-2024 (SdEP 2024, T10)
mat = pd.DataFrame({
    "SC menor": [23114, 22564, 22743, 24786, 25430, 26050, 26681, 27883, 17697, 21447, 21663, 21598, 22014],
    "SC mayor": [52171, 52918, 53218, 56141, 60134, 64028, 66211, 66492, 61118, 58429, 60761, 62059, 65601],
    "Medio menor": [69928, 70716, 72214, 73754, 75865, 81394, 82670, 84787, 75630, 75699, 74786, 74746, 77436],
    "Medio mayor": [138491, 142791, 149846, 150459, 154068, 157649, 164827, 163891, 149704, 133795, 143451, 146018, 138119],
    "NT1": [206601, 216931, 222612, 227445, 223959, 222304, 222996, 239016, 232051, 215140, 210649, 208133, 193652],
    "NT2": [225273, 232736, 241921, 243453, 245912, 241486, 236698, 234745, 244706, 241350, 230335, 219284, 214112],
}, index=anios)
mat["Sala cuna"] = mat["SC menor"] + mat["SC mayor"]
mat["Nivel medio"] = mat["Medio menor"] + mat["Medio mayor"]
mat["Transición"] = mat.NT1 + mat.NT2
mat["Total"] = mat[["Sala cuna", "Nivel medio", "Transición"]].sum(axis=1)
mat["fuente"] = ["SdEP 2018, T18"] * 7 + ["SdEP 2024, T10"] * 6
mat.to_csv(os.path.join(out, "o1_matricula_subnivel_2012_2024.csv"))

# cobertura por subnivel (%): 2012-2018 (SdEP 2018, T19) + 2019-2024 (SdEP 2024, T18)
cob = pd.DataFrame({
    "SC menor": [9.3, 9.2, 9.3, 9.9, 10.4, 11.2, 11.7, 12.1, 7.5, 9.0, 9.1, 9.1, 9.3],
    "SC mayor": [20.7, 21.4, 21.8, 22.9, 24.1, 26.1, 28.3, 29.0, 26.4, 24.8, 25.6, 26.1, 27.7],
    "Medio menor": [27.5, 28.0, 29.1, 30.2, 30.8, 32.4, 33.4, 35.8, 32.6, 32.5, 31.7, 31.5, 32.6],
    "Medio mayor": [54.8, 56.2, 59.3, 60.6, 62.9, 63.7, 65.1, 65.5, 62.6, 57.4, 61.6, 61.9, 58.1],
    "NT1": [83.8, 85.7, 87.5, 89.9, 90.0, 90.3, 89.5, 93.4, 91.8, 89.5, 90.3, 89.3, 82.1],
    "NT2": [94.0, 94.3, 95.5, 95.5, 97.0, 96.5, 95.4, 93.2, 94.7, 95.1, 95.7, 93.9, 91.8],
    "Total": [47.9, 49.3, 50.9, 51.9, 52.8, 53.8, 54.8, 56.2, 53.9, 52.1, 52.3, 51.7, 50.2],
}, index=anios)
cob["fuente"] = ["SdEP 2018, T19"] * 7 + ["SdEP 2024, T18"] * 6
cob.to_csv(os.path.join(out, "o2_cobertura_subnivel_2012_2024.csv"))

# matrícula por dependencia 2019-2024 (SdEP 2024, T8)
dep = pd.DataFrame({
    "JUNJI": [194298, 168907, 173837, 168547, 170359, 172951],
    "Integra": [88929, 81406, 80513, 78354, 78492, 79196],
    "Jardín particular (RO/AF)": [7254, 4363, 2942, 4554, 4602, 3978],
    "Escuela municipal": [126914, 123563, 106345, 105970, 105004, 93827],
    "Escuela SLEP": [6536, 11890, 17294, 17423, 17107, 20863],
    "Escuela part. subvencionada": [345697, 345721, 324529, 323588, 314673, 299937],
    "Escuela part. pagada": [47186, 45056, 40400, 43209, 41601, 40182],
}, index=range(2019, 2025))
dep.to_csv(os.path.join(out, "o3_matricula_dependencia_2019_2024.csv"))

# ---- Figura 6: matrícula por nivel ----
fig, ax = plt.subplots(figsize=(7, 3.4))
for col, c in [("Transición", C1), ("Nivel medio", C2), ("Sala cuna", C3)]:
    s = mat[col] / 1000
    ax.plot(s.index, s, color=c, lw=2, marker="o", ms=4)
    ax.text(2024.3, s.iloc[-1], col, color=INK, va="center", fontsize=9)
ax.set_ylabel("Miles de párvulos")
ax.set_xlim(2011.5, 2026.3)
ax.set_ylim(0, 520)
ax.set_xticks([2012, 2014, 2015, 2016, 2018, 2020, 2022, 2024])
estilo(ax)
ax.text(2018.6, 505, "Informe SdEP 2024", fontsize=7.5, color=MUTED)
ax.text(2018.4, 505, "Informe SdEP 2018", fontsize=7.5, color=MUTED, ha="right")
fig.tight_layout()
fig.savefig(os.path.join(fig_dir, "f6_sdep_matricula_nivel.png"), dpi=200)
plt.close(fig)

# ---- Figura 7: cobertura por subnivel (2 paneles: SC y medio / transición) ----
fig, axs = plt.subplots(1, 2, figsize=(7.4, 3.4), sharey=True)
for ax, cols, tit in [(axs[0], [("Medio mayor", C1), ("Medio menor", C2), ("SC mayor", C3), ("SC menor", C4)], "Sala cuna y nivel medio"),
                      (axs[1], [("NT2", C1), ("NT1", C2), ("Total", "#555555")], "Transición y total")]:
    for col, c in cols:
        ls = "--" if col == "Total" else "-"
        ax.plot(cob.index, cob[col], color=c, lw=2, ls=ls, marker="o", ms=3.5)
        ax.text(2024.4, cob[col].iloc[-1], col, color=INK, va="center", fontsize=8)
    ax.set_title(tit, fontsize=10, loc="left", color=INK)
    ax.set_xlim(2011.5, 2027.5)
    ax.set_xticks([2012, 2015, 2018, 2021, 2024])
    estilo(ax)
axs[0].set_ylim(0, 100)
axs[0].set_ylabel("Cobertura oficial (%)")
fig.tight_layout()
fig.savefig(os.path.join(fig_dir, "f7_sdep_cobertura_subnivel.png"), dpi=200)
plt.close(fig)

# ---- Figura 8: matrícula por dependencia, índice 2019 = 100 ----
g = pd.DataFrame({
    "JUNJI": dep.JUNJI,
    "Integra": dep.Integra,
    "Escuelas públicas (municipal + SLEP)": dep["Escuela municipal"] + dep["Escuela SLEP"],
    "Particulares (subv., pagadas y jardines)": dep["Escuela part. subvencionada"] + dep["Escuela part. pagada"] + dep["Jardín particular (RO/AF)"],
})
idx = 100 * g / g.iloc[0]
idx.to_csv(os.path.join(out, "o4_indice_dependencia_2019_100.csv"))
fig, ax = plt.subplots(figsize=(7, 3.8))
offs = {"JUNJI": 0.6, "Integra": -0.4, "Escuelas públicas (municipal + SLEP)": 0, "Particulares (subv., pagadas y jardines)": 0}
for (col, c) in zip(idx.columns, [C1, C2, C3, C4]):
    ax.plot(idx.index, idx[col], color=c, lw=2, marker="o", ms=4, label=f"{col}: {idx[col].iloc[-1]:.0f} en 2024")
ax.set_ylabel("Matrícula (2019 = 100)")
ax.set_xlim(2018.8, 2024.2)
ax.legend(frameon=False, fontsize=8, loc="upper center", bbox_to_anchor=(0.5, -0.1), ncol=2)
ax.set_xticks(range(2019, 2025))
ax.spines[["top", "right"]].set_visible(False)
ax.grid(axis="y", color=GRID, linestyle="--", linewidth=0.8)
fig.tight_layout()
fig.savefig(os.path.join(fig_dir, "f8_sdep_dependencia_indice.png"), dpi=200)
plt.close(fig)

print(mat.loc[[2012, 2015, 2018, 2019, 2024], ["Sala cuna", "Nivel medio", "Transición", "Total"]])
print(idx.round(1))
