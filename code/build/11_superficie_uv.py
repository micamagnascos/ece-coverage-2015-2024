# -*- coding: utf-8 -*-
"""Superficie (km2) de cada UV, para subir al RIS, y tabla descriptiva local.

Limites 2024 (shapefile publico), area en EPSG:32719 (metros).
Solo geografia: no tiene datos de personas ni de jardines.
En el RIS, 35_superficie_extra.do clasifica cada UV en grande / chica
(sobre / bajo la mediana de las UV de la muestra, muestra_t1 == 1).

Input:  data/raw/unidades-vecinales_2024/UnidadesVecinales_2024v4.shp
        data/final/base_cobertura_cp.dta (solo para la tabla local)
Output: RIS/arreglos_20261121/uv_superficie.dta (id_uv_2024, superficie_km2)
        RIS/arreglos_20261121/superficie_uv_tratadas_control.csv
"""

from pathlib import Path

import geopandas as gpd
import pandas as pd

ROOT = Path(__file__).resolve().parents[2]
SHP = ROOT / "data" / "raw" / "unidades-vecinales_2024" / "UnidadesVecinales_2024v4.shp"
BASE = ROOT / "data" / "final" / "base_cobertura_cp.dta"
OUT = ROOT / "RIS" / "arreglos_20261121" / "uv_superficie.dta"
TAB = ROOT / "RIS" / "arreglos_20261121" / "superficie_uv_tratadas_control.csv"

uv = gpd.read_file(SHP)[["t_id_uv_ca", "geometry"]].to_crs("EPSG:32719")
uv["id_uv_2024"] = uv["t_id_uv_ca"].astype("int32")
uv["superficie_km2"] = (uv.geometry.area / 1e6).astype("float32")
s = uv.groupby("id_uv_2024", as_index=False)["superficie_km2"].sum()
print("UV:", len(s), " duplicadas:", len(uv) - len(s))
s.to_stata(OUT, write_index=False,
           variable_labels={"id_uv_2024": "UV (limites 2024)",
                            "superficie_km2": "Superficie de la UV en km2"})

# tabla local: tratadas vs nunca tratadas vs con jardin en 2014
b = pd.read_stata(BASE)
u = b.groupby("t_id_uv_ca").agg(g1=("g1", "first"), m=("muestra_t1", "first")).reset_index()
u["grupo"] = "con jardin 2014 (fuera)"
u.loc[(u.m == 1) & (u.g1 == 0), "grupo"] = "nunca tratadas"
u.loc[(u.m == 1) & (u.g1 > 0), "grupo"] = "tratadas"
u = u.merge(s, left_on="t_id_uv_ca", right_on="id_uv_2024", how="left")
print("UV de la base sin superficie:", u.superficie_km2.isna().sum())

med = u.loc[u.m == 1, "superficie_km2"].median()
u["sobre_mediana"] = u.superficie_km2 > med
t = u.groupby("grupo").superficie_km2.describe(percentiles=[.1, .25, .5, .75, .9])
t["pct_sobre_mediana_muestra"] = u.groupby("grupo").sobre_mediana.mean() * 100
t = t.round(2)
t.to_csv(TAB)
print("mediana muestra (muestra_t1 == 1):", round(med, 2), "km2")
print(t.to_string())
print(pd.crosstab(u.loc[u.m == 1, "sobre_mediana"], u.loc[u.m == 1, "grupo"]))
