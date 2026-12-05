# -*- coding: utf-8 -*-
"""Mapa informe 4.3 con extensión: Gran Santiago (izquierda, igual a 14_) + Chile continental (derecha).

Chile: cada UV tratada es un punto azul (no el área, para que las UV rurales grandes no dominen); recuadro sobre el Gran Santiago.
Output: output/figures/mapa_tratamiento_santiago_chile.png y .pdf
Correr desde la raíz del repo.
"""

import geopandas as gpd
import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.lines import Line2D
from matplotlib.patches import Patch, Rectangle, ConnectionPatch

CRS = 32719

C_TRAT = "#1c5cab"
C_CTRL = "#b7d3f6"
C_EXCL = "#d6d5d0"
C_RESTO = "#e4e3df"
C_BORDE = "#3d3d3a"
C_NUEVO = "#e34948"
C_VIEJO = "#0b0b0b"

uv = gpd.read_file("data/raw/unidades-vecinales_2024/UnidadesVecinales_2024v4.shp").to_crs(CRS)
b = pd.read_stata("data/final/base_cobertura_cp.dta", convert_categoricals=False).drop_duplicates("t_id_uv_ca")
b["t_id_uv_ca"] = b["t_id_uv_ca"].astype("int64").astype(str)
uv["t_id_uv_ca"] = uv["t_id_uv_ca"].astype(str)
uv = uv.merge(b[["t_id_uv_ca", "grupo_t1"]], on="t_id_uv_ca", how="left")

gs = uv[(uv["t_prov_nom"] == "SANTIAGO") | (uv["t_com_nom"] == "PUENTE ALTO") | (uv["t_com_nom"] == "SAN BERNARDO")]

j = pd.read_csv("data/build/junji_uv.csv", encoding="latin1")[["lat", "longi", "anio_apertura"]]
i = pd.read_csv("data/build/integra_uv.csv", encoding="latin1")[["lat", "longi", "anio_apertura"]]
jar = pd.concat([j, i]).dropna()
jar = gpd.GeoDataFrame(jar, geometry=gpd.points_from_xy(jar["longi"], jar["lat"]), crs=4326).to_crs(CRS)
jar = jar[jar.within(gs.union_all())]
jar["nuevo"] = jar["anio_apertura"] >= 2015

urb = gs[gs.area < 5e6]
x0, y0, x1, y1 = urb.total_bounds

# Chile continental: centroides al este de -76 de longitud (saca Isla de Pascua y Juan Fernández)
cen = uv.centroid.to_crs(4326)
ch = uv[cen.x > -76]
print("UVs Chile continental:", len(ch), " tratadas:", (ch["grupo_t1"] == 3).sum())

fig, (ax, ax2) = plt.subplots(1, 2, figsize=(11, 10), gridspec_kw={"width_ratios": [9, 2]})

# Panel izquierdo: Gran Santiago (igual a 14_)
gs[gs["grupo_t1"] == 1].plot(ax=ax, color=C_EXCL, edgecolor=C_BORDE, linewidth=0.12)
gs[gs["grupo_t1"] == 2].plot(ax=ax, color=C_CTRL, edgecolor=C_BORDE, linewidth=0.12)
gs[gs["grupo_t1"] == 3].plot(ax=ax, color=C_TRAT, edgecolor=C_BORDE, linewidth=0.12)
jar[~jar["nuevo"]].plot(ax=ax, color=C_VIEJO, markersize=22, edgecolor="white", linewidth=0.4)
jar[jar["nuevo"]].plot(ax=ax, color=C_NUEVO, markersize=38, edgecolor="white", linewidth=0.5)
ax.set_xlim(x0, x1)
ax.set_ylim(y0, y1)
ax.set_axis_off()
ax.add_patch(Rectangle((x1 - 3400, y0 + 300), 3000, 1300, facecolor="white", edgecolor="none", zorder=5))
ax.plot([x1 - 2900, x1 - 900], [y0 + 700, y0 + 700], color="#0b0b0b", linewidth=3, zorder=6)
ax.text(x1 - 1900, y0 + 950, "2 km", ha="center", fontsize=13, zorder=6)

# Panel derecho: Chile continental, sin bordes
ch.plot(ax=ax2, color=C_RESTO, edgecolor="none")
ch[ch["grupo_t1"] == 3].representative_point().plot(ax=ax2, color=C_TRAT, markersize=5)
ax2.add_patch(Rectangle((x0, y0), x1 - x0, y1 - y0, fill=False, edgecolor="#0b0b0b", linewidth=1.5, zorder=5))
ax2.set_axis_off()
ax2.set_title("Chile\n319 UV tratadas", fontsize=13, y=0.93)

# Línea que une el recuadro con el panel de Santiago
fig.add_artist(ConnectionPatch((x0, y1), (x1, y1), "data", "data", axesA=ax2, axesB=ax, color="#0b0b0b", linewidth=0.6, alpha=0.5))
fig.add_artist(ConnectionPatch((x0, y0), (x1, y0), "data", "data", axesA=ax2, axesB=ax, color="#0b0b0b", linewidth=0.6, alpha=0.5))

leyenda = [
    Patch(facecolor=C_TRAT, edgecolor=C_BORDE, label="UV tratada: abre su primer jardín 2015–2024"),
    Patch(facecolor=C_CTRL, edgecolor=C_BORDE, label="UV nunca tratada (control)"),
    Patch(facecolor=C_EXCL, edgecolor=C_BORDE, label="UV excluida: ya tenía jardín en 2014"),
    Line2D([0], [0], marker="o", color="none", markerfacecolor=C_NUEVO, markeredgecolor="white", markersize=10, label="Jardín que abre 2015–2024"),
    Line2D([0], [0], marker="o", color="none", markerfacecolor=C_VIEJO, markeredgecolor="white", markersize=9, label="Jardín que ya funcionaba en 2014"),
]
fig.legend(handles=leyenda, loc="lower center", ncol=2, frameon=False, fontsize=13, bbox_to_anchor=(0.5, 0.0))

fig.tight_layout(rect=(0, 0.08, 1, 1))
fig.savefig("output/figures/mapa_tratamiento_santiago_chile.png", dpi=300, bbox_inches="tight")
fig.savefig("output/figures/mapa_tratamiento_santiago_chile.pdf", bbox_inches="tight")
