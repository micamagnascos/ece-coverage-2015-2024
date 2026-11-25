# Cifras de contexto para el capítulo "Educación parvularia en Chile" (tesis)
# Calcula centros, capacidad, matrícula y lista de espera desde las bases del repo
# y guarda tablas (csv) y figuras (png) en docs/cifras_contexto/.
# Correr desde la raíz del repo: python3 docs/cifras_contexto/cifras_contexto.py
import os
import pandas as pd
import matplotlib.pyplot as plt

out = "docs/cifras_contexto"
fig_dir = os.path.join(out, "fig")
os.makedirs(fig_dir, exist_ok=True)

C1, C2, C3 = "#2f5aa8", "#5b8fd9", "#c0702a"   # paleta validada (dataviz)
INK, MUTED, GRID = "#222222", "#666666", "#e3e3e3"
plt.rcParams.update({"font.family": "Helvetica", "font.size": 10,
                     "axes.edgecolor": MUTED, "axes.labelcolor": INK,
                     "xtick.color": MUTED, "ytick.color": MUTED})


def estilo(ax):
    ax.spines[["top", "right"]].set_visible(False)
    ax.grid(axis="y", color=GRID, linestyle="--", linewidth=0.8)
    ax.set_axisbelow(True)


# ---------------------------------------------------------------
# 1. Centros: panel UV x año de la tesis (años de apertura corregidos)
# ---------------------------------------------------------------
b = pd.read_stata("data/final/base_cobertura_cp.dta")
b["jotros"] = b.n_junji - b.n_clas_dir
st = b.groupby("anio")[["n_clas_dir", "n_clas_terc", "n_alternativo", "n_conv_alim",
                        "jotros", "n_junji", "n_integra", "n_total"]].sum()
st.index = st.index.astype(int)
st.to_csv(os.path.join(out, "t1_stock_centros_panel.csv"))
ap = st[["n_clas_dir", "jotros", "n_integra", "n_total"]].diff().loc[2015:]
ap.to_csv(os.path.join(out, "t2_aperturas_netas_panel.csv"))

fig, ax = plt.subplots(figsize=(7, 3.4))
x = ap.index
ax.bar(x, ap.n_clas_dir, color=C1, label="JUNJI adm. directa", width=0.7, edgecolor="white", linewidth=1)
ax.bar(x, ap.jotros, bottom=ap.n_clas_dir, color=C2, label="JUNJI VTF y otros", width=0.7, edgecolor="white", linewidth=1)
ax.bar(x, ap.n_integra, bottom=ap.n_clas_dir + ap.jotros.clip(lower=0), color=C3, label="Integra", width=0.7, edgecolor="white", linewidth=1)
for xi, t in zip(x, ap.n_total):
    ax.text(xi, max(t, 0) + 4, f"{int(t)}", ha="center", va="bottom", fontsize=8, color=INK)
ax.set_xticks(x)
ax.set_ylabel("Centros nuevos")
ax.legend(frameon=False, ncol=3, loc="upper right", fontsize=8.5)
estilo(ax)
fig.tight_layout()
fig.savefig(os.path.join(fig_dir, "f1_aperturas.png"), dpi=200)
plt.close(fig)

# JUNJI administrativo (transparencia SAIP 5325): establecimientos por programa
j = pd.read_excel("data/raw/raw_junji/SAIP_5325 (2009-).xlsx", sheet_name="base")
prog = {1: "Adm. directa", 2: "Alternativo", 3: "Educ. para la familia", 4: "VTF",
        5: "Estacional", 6: "Convenio alimentación", 7: "Transitorio"}
j["prog"] = j.COD_PROG.map(prog)
est = j.groupby(["prog", "AÑO"]).COD_ESTABLEC.nunique().unstack()
est.to_csv(os.path.join(out, "t3_junji_establecimientos_programa.csv"))

# ---------------------------------------------------------------
# 2. Capacidad y matrícula
# ---------------------------------------------------------------
jj = j[~j.COD_PROG.isin([3, 5, 7])].copy()       # mismo universo que la tesis
niv = {0: "Sala cuna", 1: "Sala cuna", 2: "Sala cuna", 7: "Sala cuna",
       3: "Nivel medio", 4: "Nivel medio", 11: "Nivel medio",
       8: "Medio y transición (grupos mixtos)", 9: "Medio y transición (grupos mixtos)",
       5: "Transición", 6: "Transición"}
jj["niv"] = jj.COD_NIVEL.map(niv)
jcm = jj.groupby("AÑO")[["CAPACIDAD", "MATRÍCULA"]].sum()
jcm.columns = ["junji_cap", "junji_mat"]
jniv = jj.pivot_table(index="AÑO", columns="niv", values="MATRÍCULA", aggfunc="sum")
jniv.to_csv(os.path.join(out, "t5_junji_matricula_nivel.csv"))

# JUNJI 2024: maestro SAIP 5446 (centros con inicio de funcionamiento)
m = pd.read_excel("data/raw/raw_junji/SAIP_5446.xlsx", sheet_name="Maestro_UE").drop_duplicates()
cc = ["Capacidad_SC", "Capacidad_NM", "Capacidad_TR", "Capacidad_HE", "Num_Matriculados"]
for v in cc:
    m[v] = pd.to_numeric(m[v], errors="coerce")
m = m[(m.Estado_General == "Con Inicio De Funcionamiento") & (m.Programa != "Educ. Para La Familia")]
junji24 = m[cc].sum()
junji24["cap_tot"] = m[cc[:4]].sum().sum()
junji24["n_centros"] = len(m)
junji24.to_csv(os.path.join(out, "t6_junji_2024_maestro.csv"))

# Integra: capacidad y matrícula jornada normal (FU001T0001258)
fi = "data/raw/raw_integra/FU001T0001258_capacidad_matricula_y_extension_horaria_2010_.xlsx"
xi_ = pd.ExcelFile(fi)
filas = []
for s in xi_.sheet_names:
    r = xi_.parse(s, header=None)
    corte = [v for v in r.iloc[:5, 0] if isinstance(v, str)][0].replace("CAPACIDAD Y MATRICULA ", "")
    h = r.index[r.iloc[:, 0].astype(str).str.contains("Nombre Regi")][0]
    d = r.iloc[h + 2:, :7].dropna(subset=[2])
    filas.append({"AÑO": int(s), "integra_cap": pd.to_numeric(d[5], errors="coerce").sum(),
                  "integra_mat": pd.to_numeric(d[6], errors="coerce").sum(),
                  "integra_centros": d[2].nunique(), "integra_corte": corte})
icm = pd.DataFrame(filas).set_index("AÑO").sort_index()

cm = icm.join(jcm, how="outer")
cm.loc[2024, ["junji_cap", "junji_mat"]] = [junji24["cap_tot"], junji24["Num_Matriculados"]]
cm = cm.loc[2010:]
cm["junji_ocup"] = cm.junji_mat / cm.junji_cap
cm["integra_ocup"] = cm.integra_mat / cm.integra_cap
cm.to_csv(os.path.join(out, "t4_capacidad_matricula.csv"))

# Integra: matrícula por nivel, noviembre 2015-2024 (FUN001T0001559)
fn = [f for f in os.listdir("data/raw/raw_integra") if f.startswith("FUN001T0001559")][0]
xn = pd.ExcelFile(os.path.join("data/raw/raw_integra", fn))
filas = []
for s in xn.sheet_names:
    r = xn.parse(s, header=None)
    h = r.index[r.iloc[:, 0].astype(str).str.contains("Región Geogr")][0]
    d = r.iloc[h + 1:].copy()
    d.columns = r.iloc[h]
    d["Matricula"] = pd.to_numeric(d["Matricula"], errors="coerce")
    g = d.groupby("Nombre Nivel").Matricula.sum()
    g.name = int(s)
    filas.append(g)
iniv = pd.DataFrame(filas).sort_index()
iniv.to_csv(os.path.join(out, "t7_integra_matricula_nivel_detalle.csv"))
# agrupación: heterogéneo -> medio (como en Desafíos, 01_jardines_2024.do)
grp = {"SALA CUNA": "Sala cuna", "SALA CUNA MAYOR": "Sala cuna", "SALA CUNA MENOR": "Sala cuna",
       "SALA CUNA MEN0R": "Sala cuna", "MEDIO MAYOR": "Nivel medio", "MEDIO MENOR": "Nivel medio",
       "MEDIOS": "Nivel medio", "HETEROGENEO": "Nivel medio", "TRANSICIONES": "Transición",
       "TRANSICIÓN MAYOR": "Transición", "TRANSICIÓN MENOR": "Transición"}
iniv.columns = [str(c).strip() for c in iniv.columns]
iniv_g = iniv.T.groupby(lambda c: grp.get(c, "Sin nivel")).sum().T
iniv_g.to_csv(os.path.join(out, "t7b_integra_matricula_nivel.csv"))

# Figura 2: capacidad y matrícula (JUNJI e Integra), en miles
fig, axs = plt.subplots(1, 2, figsize=(7.2, 3.2), sharey=False)
for ax, inst, col, tit in [(axs[0], "junji", C1, "JUNJI"), (axs[1], "integra", C3, "Integra")]:
    s_cap = cm[f"{inst}_cap"] / 1000
    s_mat = cm[f"{inst}_mat"] / 1000
    ax.plot(s_cap.index, s_cap, color=col, lw=2, marker="o", ms=4, label="Capacidad")
    ax.plot(s_mat.index, s_mat, color=col, lw=2, ls="--", marker="o", ms=4, mfc="white", label="Matrícula")
    ax.set_title(tit, fontsize=10, loc="left", color=INK)
    ax.set_xticks([2010, 2014, 2018, 2022, 2024])
    estilo(ax)
    ax.legend(frameon=False, fontsize=8, loc="lower right")
axs[0].set_ylabel("Miles de párvulos")
fig.tight_layout()
fig.savefig(os.path.join(fig_dir, "f2_capacidad_matricula.png"), dpi=200)
plt.close(fig)

# Figura 3: ocupación (matrícula / capacidad)
fig, ax = plt.subplots(figsize=(7, 3))
for inst, col, lab in [("junji", C1, "JUNJI"), ("integra", C3, "Integra")]:
    s = cm[f"{inst}_ocup"] * 100
    ax.plot(s.index, s, color=col, lw=2, marker="o", ms=4)
    ax.text(s.index[-1] + 0.3, s.iloc[-1], lab, color=INK, va="center", fontsize=9)
ax.set_ylabel("Matrícula / capacidad (%)")
ax.set_ylim(80, 100)
ax.set_xlim(2009.5, 2025.5)
ax.set_xticks([2010, 2012, 2014, 2016, 2018, 2020, 2022, 2024])
estilo(ax)
fig.tight_layout()
fig.savefig(os.path.join(fig_dir, "f3_ocupacion.png"), dpi=200)
plt.close(fig)

# ---------------------------------------------------------------
# 3. Lista de espera JUNJI (transparencia SAIP AJ010T0006789)
# ---------------------------------------------------------------
le = pd.read_excel("Trabajo Desafíos/solicitud transparencia/"
                   "Respuesta_a_su_solicitud_de_información_AJ010T0006789/Lista_Espera.xlsx")
v = "N° niños y niñas en lista de espera"
le.groupby(["Año", "Fecha de corte", "Sistema"])[v].agg(["sum", "count"]).to_csv(
    os.path.join(out, "t8_lista_espera_cortes.csv"))
l24 = le[le["Año"] == 2024].copy()
nivle = {"SALA CUNA MENOR": "Sala cuna", "SALA CUNA MAYOR": "Sala cuna",
         "SALA CUNA HETEROGENEA": "Sala cuna", "NIVEL MEDIO MENOR": "Nivel medio",
         "NIVEL MEDIO MAYOR": "Nivel medio", "NIVEL MEDIO MIXTO": "Nivel medio",
         "MEDIO Y TRANS. CONVENCIONAL": "Medio y transición (grupos mixtos)",
         "MEDIO Y TRANS. NO CONVENCIONAL": "Medio y transición (grupos mixtos)",
         "TRANSICION I": "Transición", "TRANSICION II": "Transición"}
l24["niv"] = l24.Nivel.map(nivle)
l24.groupby("niv")[v].sum().to_csv(os.path.join(out, "t9_espera2024_nivel.csv"))
l24.groupby("Programa")[v].sum().to_csv(os.path.join(out, "t10_espera2024_programa.csv"))

# espera y capacidad por región (capacidad 2024 del maestro SAIP 5446)
reg_e = l24.groupby("Región")[v].sum()
m["cap"] = m[cc[:4]].sum(axis=1)
reg_c = m.groupby("Region").cap.sum()
corto = {"REGION DE ANTOFAGASTA": "Antofagasta", "REGION DE ARICA Y PARINACOTA": "Arica y Parinacota",
         "REGION DE ATACAMA": "Atacama", "REGION DE AYSEN DEL GRAL. CARLOS IBANEZ": "Aysén",
         "REGION DE COQUIMBO": "Coquimbo", "REGION DE DE LA ARAUCANIA": "La Araucanía",
         "REGION DE LOS LAGOS": "Los Lagos", "REGION DE LOS RIOS": "Los Ríos",
         "REGION DE MAGALLANES Y LA ANTARTICA": "Magallanes", "REGION DE NUBLE": "Ñuble",
         "REGION DE TARAPACA": "Tarapacá", "REGION DE VALPARAISO": "Valparaíso",
         "REGION DEL BIOBIO": "Bío Bío", "REGION DEL LIB. GRAL. BERNARDO O HIGGINS": "O'Higgins",
         "REGION DEL MAULE": "Maule", "REGION METROPOLITANA DE SANTIAGO": "Metropolitana"}
reg_e.index = reg_e.index.map(corto)
reg = pd.DataFrame({"espera": reg_e, "capacidad_2024": reg_c})
reg["espera_por_100_cupos"] = 100 * reg.espera / reg.capacidad_2024
reg.to_csv(os.path.join(out, "t11_espera2024_region.csv"))
print("Regiones lista espera:", list(reg_e.index))
print("Regiones maestro:", list(reg_c.index))

reg = reg.sort_values("espera_por_100_cupos")
fig, ax = plt.subplots(figsize=(7, 4.2))
ax.barh(reg.index, reg.espera_por_100_cupos, color=C1, height=0.7)
for yi, (val, n) in enumerate(zip(reg.espera_por_100_cupos, reg.espera)):
    ax.text(val + 0.8, yi, f"{val:.0f}  ({int(n):,} niños)".replace(",", "."), va="center", fontsize=8, color=INK)
ax.set_xlim(0, 95)
ax.set_xlabel("Niños en lista de espera por cada 100 cupos JUNJI (oct. 2024)")
ax.spines[["top", "right"]].set_visible(False)
ax.grid(axis="x", color=GRID, linestyle="--", linewidth=0.8)
ax.set_axisbelow(True)
ax.tick_params(axis="y", labelsize=8)
fig.tight_layout()
fig.savefig(os.path.join(fig_dir, "f4_espera_region.png"), dpi=200)
plt.close(fig)

print(st.loc[[2014, 2024]])
print(est[[2014, 2019, 2023]])
print(cm.round(3))
print(jniv.loc[[2014, 2019, 2023]])
print(iniv_g)
print(junji24)
print(l24.groupby("niv")[v].sum(), l24[v].sum(), l24["Código establecimiento"].nunique())
print(reg.sort_values("espera", ascending=False))
