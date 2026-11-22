# -*- coding: utf-8 -*-
"""Lista de pares UV - UV vecina (pegada), para subir al RIS.

Misma definicion de vecina que 08_vecina_jardin_uv.py: comparte borde o
vertice (contiguidad queen), limites 2024, buffer de 10 m.
Solo geografia: no tiene datos de personas ni de jardines.
En el RIS, 31_vecinas_extra.do calcula con esta lista el primer año en que
abre un jardin en alguna vecina (g1_vec).

Input:  data/raw/unidades-vecinales_2024/UnidadesVecinales_2024v4.shp
Output: RIS/arreglos_20261121/pares_vecinas_uv.dta (id_uv_2024, id_vecina)
"""

from pathlib import Path

import geopandas as gpd

ROOT = Path(__file__).resolve().parents[2]
SHP = ROOT / "data" / "raw" / "unidades-vecinales_2024" / "UnidadesVecinales_2024v4.shp"
OUT = ROOT / "RIS" / "arreglos_20261121" / "pares_vecinas_uv.dta"

uv = gpd.read_file(SHP)[["t_id_uv_ca", "geometry"]].to_crs("EPSG:32719")
uv["t_id_uv_ca"] = uv["t_id_uv_ca"].astype(int)
uv["geometry"] = uv.geometry.make_valid()

buf = uv.copy()
buf["geometry"] = buf.geometry.buffer(10)
p = gpd.sjoin(buf, uv, how="inner", predicate="intersects")
p = p[p["t_id_uv_ca_left"] != p["t_id_uv_ca_right"]]
p = p[["t_id_uv_ca_left", "t_id_uv_ca_right"]].drop_duplicates()
p.columns = ["id_uv_2024", "id_vecina"]
p = p.astype("int32")

print("pares:", len(p), " UV con al menos una vecina:", p["id_uv_2024"].nunique())
p.to_stata(OUT, write_index=False,
           variable_labels={"id_uv_2024": "UV (limites 2024)",
                            "id_vecina": "UV pegada (queen, buffer 10 m)"})
