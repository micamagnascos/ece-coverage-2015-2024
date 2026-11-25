# -*- coding: utf-8 -*-
"""Genera tabla_literatura.tex, fichas_papers.tex y mapa_literatura.tex desde papers.py.

Uso:  python3 generar_tex.py   (desde esta carpeta)
"""
import re
import os

from papers import PAPERS, PROYECTO, REGIONES, METODOS, POLITICAS, DATOS

AQUI = os.path.dirname(os.path.abspath(__file__))

for p in PAPERS:
    p["anio"] = int(re.search(r"(\d{4})", p["cita"]).group(1))

SYM = {"+": r"\sympos", "-": r"\symneg", "0": r"\symnul", "mix": r"\symmix", None: r"\symna"}
CHIP = {"+": r"\chippos", "-": r"\chipneg", "0": r"\chipnul", "mix": r"\chipmix"}
REG = dict(REGIONES)
MET = {k: v.replace("\\\\", " ") for k, v in METODOS}

def seccion(p):
    return p.get("seccion", "L" if p["eje"] == "L" else "F")


laborales = sorted([p for p in PAPERS if seccion(p) == "L"], key=lambda p: p["anio"])
fertilidad = sorted([p for p in PAPERS if seccion(p) == "F"], key=lambda p: p["anio"])


def nombre(p):
    """Nombre corto para sellos, con marca top 5."""
    s = p["corto"]
    if p.get("top5"):
        s += r"\,\topcinco"
    return s


# ======================================================================
# 1. TABLA IMPRESA (horizontal)
# ======================================================================
def fila_tabla(i, p):
    rev = r"\textit{" + p["revista"] + "}"
    if p.get("top5"):
        rev += r" \topcinco"
    paper = r"\textbf{" + p["cita"] + r"}\newline " + rev
    pais = r"\textbf{" + p["pais"] + r"}\newline " + p["politica_txt"]
    datos = r"\textcolor{steel}{\textbf{" + DATOS[p["datos"]] + r"}}\newline " + p["datos_txt"]
    metodo = r"\textcolor{steel}{\textbf{" + MET[p["metodo"]] + r"}}\newline " + p["metodo_txt"]
    emp = SYM[p["emp"]] + " " + (p["t_emp"] if p["emp"] else "")
    fert = SYM[p["fert"]] + " " + (p["t_fert"] if p["fert"] else "")
    return " & ".join([str(i), paper, pais, datos, metodo, emp, fert, p["mecanismo"]]) + r" \\ \midrule"


def tabla():
    out = []
    out.append(r"""\documentclass[9pt]{extarticle}
\usepackage[letterpaper,landscape,margin=1.1cm,top=1.3cm,bottom=1.3cm]{geometry}
\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[spanish,es-noshorthands,es-nodecimaldot]{babel}
\usepackage{lmodern}
\usepackage{microtype}
\usepackage[table]{xcolor}
\usepackage[most]{tcolorbox}
\usepackage{longtable,array,booktabs}
\usepackage{fancyhdr}
\input{estilo_lit.tex}
\renewcommand{\familydefault}{\sfdefault}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small\textcolor{navy}{\textbf{Revisión de literatura}} \textcolor{graytext}{· Educación parvularia, empleo materno y fertilidad}}
\fancyhead[R]{\small\textcolor{graytext}{Reunión 21/11/2026}}
\fancyfoot[R]{\small\textcolor{graytext}{\thepage}}
\renewcommand{\headrulewidth}{0.4pt}
\setlength{\tabcolsep}{3.5pt}
\renewcommand{\arraystretch}{1.15}
\newcolumntype{L}[1]{>{\raggedright\arraybackslash\scriptsize}p{#1}}
\newcommand{\seccion}[1]{\multicolumn{8}{l}{\normalsize\textcolor{navy}{\textbf{#1}}}\\[2pt]}
\begin{document}
\noindent{\small \textbf{Leyenda:} \sympos{} positivo \quad \symnul{} nulo \quad \symneg{} negativo \quad \symmix{} mixto o heterogéneo \quad \symna{} no lo mide \quad \topcinco{} revista top 5 (AER, JPE, QJE, Econometrica, REStud)}
\vspace{4pt}

\begin{longtable}{L{0.35cm}L{3.3cm}L{3.9cm}L{3.1cm}L{3.9cm}L{2.5cm}L{2.5cm}L{4.2cm}}
\toprule
\textbf{\#} & \textbf{Paper} & \textbf{País y política} & \textbf{Datos} & \textbf{Método} & \textbf{Empleo materno} & \textbf{Fertilidad} & \textbf{Mecanismo / idea clave} \\
\midrule
\endhead
\bottomrule
\endfoot
""")
    i = 1
    out.append(r"\seccion{Mercado laboral}")
    for p in laborales:
        out.append(fila_tabla(i, p))
        i += 1
    out.append(r"\seccion{Fertilidad (incluye los que miden ambos resultados)}")
    for p in fertilidad:
        out.append(fila_tabla(i, p))
        i += 1
    q = PROYECTO
    out.append(r"\seccion{Este proyecto}")
    out.append(" & ".join([
        r"$\star$",
        r"\textbf{Este proyecto}\newline \textit{Chile, 2015--2024}",
        r"\textbf{Chile}\newline " + q["politica_txt"],
        r"\textcolor{steel}{\textbf{" + DATOS[q["datos"]] + r"}}\newline " + q["datos_txt"],
        r"\textcolor{steel}{\textbf{" + MET[q["metodo"]] + r"}}\newline " + q["metodo_txt"],
        SYM[q["emp"]] + " " + q["t_emp"],
        SYM[q["fert"]] + " " + q["t_fert"],
        r"Matrícula +3,0 pp (9,5\%) de inmediato; empleo e ingreso suben de forma gradual; fertilidad sin cambio claro, igual con y sin hijos previos.",
    ]) + r" \\")
    out.append(r"""\end{longtable}
\end{document}
""")
    return "\n".join(out)


# ======================================================================
# 2. FICHAS (beamer, una slide por paper)
# ======================================================================
def ficha(p):
    sellos = []
    if p["emp"]:
        sellos.append(r"Empleo " + SYM[p["emp"]])
    if p["fert"]:
        sellos.append(r"Fertilidad " + SYM[p["fert"]])
    rev = r"\textit{" + p["revista"] + "}"
    if p.get("top5"):
        rev += r" \topcinco"
    linea = rev + r" \quad·\quad " + p["pais"] + r" \quad·\quad " + r" \quad ".join(sellos)

    res = []
    if p["emp"]:
        res.append(r"\textbf{\textcolor{navy}{Empleo materno}} " + SYM[p["emp"]] + r"\par " + p["emp_txt"])
    if p["fert"]:
        res.append(r"\textbf{\textcolor{navy}{Fertilidad}} " + SYM[p["fert"]] + r"\par " + p["fert_txt"])
    res_txt = r"\par\smallskip ".join(res)

    return rf"""
\begin{{frame}}[t]
\frametitle{{{p['cita']}}}
\vspace{{-6pt}}
{{\footnotesize\textcolor{{graytext}}{{``{p['titulo']}''}}}}\par
\vspace{{2pt}}
{{\footnotesize {linea}}}
\vspace{{4pt}}

\begin{{columns}}[T,onlytextwidth]
\begin{{column}}{{0.47\textwidth}}
\footnotesize
\textbf{{\textcolor{{navy}}{{Pregunta}}}}\par {p['pregunta']}\par\medskip
\textbf{{\textcolor{{navy}}{{Política}}}}\par {p['politica_txt']}\par\medskip
\textbf{{\textcolor{{navy}}{{Datos}}}} \textcolor{{steel}}{{({DATOS[p['datos']]})}}\par {p['datos_txt']}\par\medskip
\textbf{{\textcolor{{navy}}{{Método}}}} \textcolor{{steel}}{{({MET[p['metodo']]})}}\par {p['metodo_txt']}. Variación: {p['nivel']}.
\end{{column}}
\begin{{column}}{{0.49\textwidth}}
\footnotesize
{res_txt}\par\smallskip
\textbf{{\textcolor{{navy}}{{Mecanismo}}}}\par {p['mecanismo']}\par\smallskip
\begin{{tcolorbox}}[colback=bgpanel, colframe=steel, boxrule=0.5pt, arc=2pt, left=4pt, right=4pt, top=2pt, bottom=2pt, toptitle=1pt, bottomtitle=1pt,
  fontupper=\footnotesize, title={{Relación con nuestro proyecto}}, fonttitle=\footnotesize\bfseries, coltitle=white, colbacktitle=steel]
{p['relacion']}
\end{{tcolorbox}}
\end{{column}}
\end{{columns}}
\end{{frame}}
"""


def fichas():
    out = [r"""\documentclass[aspectratio=169,10pt]{beamer}
\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[spanish,es-noshorthands,es-nodecimaldot]{babel}
\usepackage{lmodern}
\usepackage[most]{tcolorbox}
\input{estilo_lit.tex}
\usetheme{default}
\setbeamertemplate{navigation symbols}{}
\setbeamercolor{normal text}{fg=black,bg=white}
\setbeamercolor{structure}{fg=navy}
\setbeamercolor{frametitle}{fg=navy,bg=white}
\setbeamerfont{frametitle}{series=\bfseries,size=\large}
\setbeamertemplate{footline}{\hfill\textcolor{graytext}{\scriptsize\insertframenumber\hspace{8pt}}\vspace{4pt}}
\setbeamertemplate{itemize item}{\textcolor{steel}{\textbullet}}
\begin{document}

\begin{frame}
\vspace{30pt}
{\Large\textbf{\textcolor{navy}{Fichas de papers}}}\par\medskip
{\large Educación parvularia, empleo materno y fertilidad}\par\bigskip
{\small\textcolor{graytext}{Una slide por paper · Reunión de literatura, 21 de noviembre de 2026}}\par\vspace{20pt}
{\footnotesize \sympos{} positivo \quad \symnul{} nulo \quad \symneg{} negativo \quad \symmix{} mixto o heterogéneo \quad \topcinco{} revista top 5}
\end{frame}
"""]
    # índice
    def item(p, n):
        s = [SYM[p["emp"]] if p["emp"] else "", SYM[p["fert"]] if p["fert"] else ""]
        return rf"\item[{n}.] {p['cita']} \textcolor{{graytext}}{{· {p['pais']}}} " + " ".join(x for x in s if x)
    n = 4  # portada, índice y separador de empleo
    izq, der = [], []
    for p in laborales:
        izq.append(item(p, n)); n += 1
    n += 1  # separador de fertilidad
    for p in fertilidad:
        der.append(item(p, n)); n += 1
    out.append(r"""
\begin{frame}[t]
\frametitle{Índice (número de slide)}
\begin{columns}[T,onlytextwidth]
\begin{column}{0.52\textwidth}
\textbf{\textcolor{navy}{Mercado laboral}}
\scriptsize
\begin{itemize}\setlength{\itemsep}{1pt}
""" + "\n".join(izq) + r"""
\end{itemize}
\end{column}
\begin{column}{0.46\textwidth}
\textbf{\textcolor{navy}{Fertilidad}}
\scriptsize
\begin{itemize}\setlength{\itemsep}{1pt}
""" + "\n".join(der) + r"""
\end{itemize}
\end{column}
\end{columns}
\end{frame}
""")
    def separador(titulo, sub):
        return rf"""
\begin{{frame}}
\vspace{{40pt}}
{{\Huge\textbf{{\textcolor{{navy}}{{{titulo}}}}}}}\par\medskip
{{\large\textcolor{{graytext}}{{{sub}}}}}
\end{{frame}}
"""
    out.append(separador("Empleo materno", f"{len(laborales)} papers, ordenados por año"))
    for p in laborales:
        out.append(ficha(p))
    out.append(separador("Fertilidad", f"{len(fertilidad)} papers, ordenados por año"))
    for p in fertilidad:
        out.append(ficha(p))
    out.append(r"\end{document}")
    return "\n".join(out)


# ======================================================================
# 3. MAPA VISUAL
# ======================================================================
def celdas(papers, campo_res, fila_key, col_key, filas, cols, con_proyecto):
    """Tabla de sellos: filas x columnas."""
    linea = []
    for fk, flab in filas:
        celdas_fila = [r"\textbf{\textcolor{navy}{" + flab + "}}"]
        for ck, _ in cols:
            sel = [p for p in papers if p[fila_key] == fk and p[col_key] == ck and p[campo_res]]
            sel = sorted(sel, key=lambda p: p["anio"])
            chips = [CHIP[p[campo_res]] + "{" + nombre(p) + "}" for p in sel]
            if con_proyecto and PROYECTO[fila_key] == fk and PROYECTO[col_key] == ck:
                chips.append(r"\chipyo{Este proyecto}")
            if chips:
                celdas_fila.append(r"\cellcolor{white}" + r"\par\vspace{2pt}".join(chips))
            else:
                celdas_fila.append(r"\cellcolor{bgpanel}\centering\arraybackslash\textcolor{graytext}{\scriptsize sin estudios}")
        linea.append(" & ".join(celdas_fila) + r" \\ \hline")
    return "\n".join(linea)


def encabezado(cols):
    return " & ".join([""] + [r"\centering\arraybackslash\textbf{\textcolor{navy}{\footnotesize " + v + "}}" for _, v in cols]) + r" \\ \hline"


def linea_tiempo():
    """Línea de tiempo por método (TikZ). x = año, carriles por método."""
    x0, esc = 2000, 0.62  # cm por año
    filas = [k for k, _ in METODOS]
    alto = {"RCT": 1.6, "RDIV": 2.0, "DID": 2.6, "DIDE": 2.6, "EF": 2.0}
    y = 0.0
    ybase = {}
    for k in reversed(filas):
        ybase[k] = y
        y += alto[k]
    total = y
    nodos = []
    todos = PAPERS + [dict(PROYECTO, anio=2026)]
    for k in filas:
        sel = sorted([p for p in todos if p["metodo"] == k], key=lambda p: (p["anio"], p["corto"]))
        carriles = []  # último x final ocupado por carril
        for p in sel:
            ancho = 0.15 * len(p["corto"]) + 1.0 + (0.75 if p.get("top5") else 0)
            xi = (p["anio"] - x0) * esc
            for c, fin in enumerate(carriles):
                if xi > fin + 0.15:
                    carriles[c] = xi + ancho
                    break
            else:
                c = len(carriles)
                carriles.append(xi + ancho)
            yy = ybase[k] + alto[k] - 0.5 - c * 0.55
            if p["eje"] == "P":
                txt = r"\chipyo{Este proyecto}"
            else:
                e = (r"{\tiny E}" + SYM[p["emp"]]) if p["emp"] else ""
                fz = (r"{\tiny\,F}" + SYM[p["fert"]]) if p["fert"] else ""
                txt = r"\chipdos{" + e + "}{" + fz + "}{" + nombre(p) + "}"
            nodos.append(rf"\node[anchor=west, inner sep=0pt] at ({xi:.2f},{yy:.2f}) {{{txt}}};")
    lineas = []
    for k, lab in METODOS:
        yb = ybase[k]
        lineas.append(rf"\draw[steellight, line width=0.3pt] (0,{yb:.2f}) -- ({(2027 - x0) * esc:.2f},{yb:.2f});")
        lab1 = lab.replace("\\\\", r"\\")
        lineas.append(rf"\node[anchor=east, align=right, font=\footnotesize\bfseries, text=navy] at (-0.2,{yb + alto[k] / 2:.2f}) {{{lab1}}};")
    for a in range(2000, 2028, 5):
        xa = (a - x0) * esc
        lineas.append(rf"\draw[graytext!40, line width=0.3pt, dashed] ({xa:.2f},0) -- ({xa:.2f},{total:.2f});")
        lineas.append(rf"\node[font=\scriptsize, text=graytext, anchor=north] at ({xa:.2f},-0.05) {{{a}}};")
    lineas.append(rf"\draw[graytext, line width=0.4pt] (0,0) -- ({(2027 - x0) * esc:.2f},0);")
    return r"\begin{tikzpicture}[yscale=1.3]" + "\n" + "\n".join(lineas + nodos) + "\n" + r"\end{tikzpicture}"


def mapa():
    cols_spec = r"|>{\raggedright\arraybackslash}p{2.5cm}|" + r">{\raggedright\arraybackslash}p{4.15cm}|" * 5
    cols_pol = r"|>{\raggedright\arraybackslash}p{2.8cm}|" + r">{\raggedright\arraybackslash}p{4.1cm}|" * 5
    reg_cols = [(k, v) for k, v in REGIONES]
    # Para la vista por política, sellos con ambos resultados
    def celdas_pol():
        lineas = []
        todos = PAPERS
        for pk, plab in POLITICAS:
            fila = [r"\textbf{\textcolor{navy}{" + plab.replace("\\\\", r"\newline ") + "}}"]
            for rk, _ in reg_cols:
                sel = sorted([p for p in todos if p["politica"] == pk and p["region"] == rk], key=lambda p: p["anio"])
                chips = []
                for p in sel:
                    e = SYM[p["emp"]] if p["emp"] else ""
                    f = SYM[p["fert"]] if p["fert"] else ""
                    pref = (r"{\tiny E}" + e if p["emp"] else "") + (r"{\tiny\,F}" + f if p["fert"] else "")
                    chips.append(r"\chipdos{" + pref + "}{}{" + nombre(p) + "}")
                if PROYECTO["politica"] == pk and PROYECTO["region"] == rk:
                    chips.append(r"\chipyo{Este proyecto}")
                if chips:
                    fila.append(r"\cellcolor{white}" + r"\par\vspace{2pt}".join(chips))
                else:
                    fila.append(r"\cellcolor{bgpanel}\centering\arraybackslash\textcolor{graytext}{\scriptsize sin estudios}")
            lineas.append(" & ".join(fila) + r" \\ \hline")
        return "\n".join(lineas)

    met_cols = METODOS
    met_cols_lab = [(k, v.replace("\\\\", r"\newline ")) for k, v in met_cols]
    reg_filas = REGIONES

    leyenda = (r"{\footnotesize \textbf{Resultado:} \sympos{} positivo \quad \symnul{} nulo \quad \symneg{} negativo "
               r"\quad \symmix{} mixto o heterogéneo \quad \topcinco{} revista top 5 \quad \chipyo{Este proyecto}}")

    return r"""\documentclass[10pt]{article}
\usepackage[letterpaper,landscape,margin=1.2cm,top=1.2cm,bottom=1.1cm]{geometry}
\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[spanish,es-noshorthands,es-nodecimaldot]{babel}
\usepackage{lmodern}
\usepackage[table]{xcolor}
\usepackage[most]{tcolorbox}
\usepackage{array,tikz}
\input{estilo_lit.tex}
\renewcommand{\familydefault}{\sfdefault}
\pagestyle{empty}
\arrayrulecolor{steellight}
\renewcommand{\arraystretch}{1.25}
\setlength{\tabcolsep}{4pt}
\newcommand{\titulo}[2]{{\Large\textbf{\textcolor{navy}{#1}}}\par\vspace{2pt}{\small\textcolor{graytext}{#2}}\par\vspace{8pt}}
\begin{document}

% ---------------------------------------------------------------- 1
\titulo{Mapa 1. Región $\times$ método}{Cada sello es un paper; el color y el símbolo indican el resultado. Las celdas grises no tienen estudios.}
{\large\textbf{\textcolor{steel}{A. Empleo materno}}}\par\vspace{3pt}
\begin{tabular}{""" + cols_spec + r"""}
\hline
""" + encabezado(met_cols_lab) + "\n" + celdas(PAPERS, "emp", "region", "metodo", reg_filas, met_cols, True) + r"""
\end{tabular}
\par\vspace{2pt}
{\scriptsize\textcolor{graytext}{Los nulos están donde el jardín reemplazó cuidado que ya existía (abuelos en Austria y Brasil, cuidado informal en Noruega en los 70). En América Latina casi todo es experimento o encuesta.}}
\par\vspace{8pt}
{\large\textbf{\textcolor{steel}{B. Fertilidad}}} {\small\textcolor{graytext}{(ninguno en revista top 5)}}\par\vspace{3pt}
\begin{tabular}{""" + cols_spec + r"""}
\hline
""" + encabezado(met_cols_lab) + "\n" + celdas(PAPERS, "fert", "region", "metodo", reg_filas, met_cols, True) + r"""
\end{tabular}
\par\vspace{2pt}
{\scriptsize\textcolor{graytext}{Los positivos están en Europa nórdica y continental. Fuera de Europa el resultado cambia: negativo en México, mixto en Quebec. En América Latina no hay estudios de jardín y fertilidad; el de México es sobre jornada escolar.}}
\par\vspace{6pt}""" + leyenda + r"""

\newpage
% ---------------------------------------------------------------- 3
\titulo{Mapa 2. Tipo de política $\times$ región}{Ambos resultados: E = empleo materno, F = fertilidad.}
\renewcommand{\arraystretch}{2.0}
\begin{tabular}{""" + cols_pol + r"""}
\hline
""" + encabezado(reg_cols) + "\n" + celdas_pol() + r"""
\end{tabular}
\par\vspace{8pt}""" + leyenda + r"""
\par\vspace{6pt}
{\footnotesize\textcolor{graytext}{\textbf{Se lee así:} la mayoría estudia expansiones de cupos (sala cuna o jardín); solo uno estudia precio (Suecia) y dos estudian jornada extendida o cuidado después del colegio (México y Chile). En sala cuna el empleo va desde efectos grandes (Noruega, niños de 2 años) hasta nulos (Brasil, donde cuidaban las abuelas): otra vez depende de qué cuidado reemplaza el jardín.}}

\newpage
% ---------------------------------------------------------------- 4
\titulo{Mapa 3. Cómo cambió la metodología en el tiempo}{Cada sello es un paper, ubicado según su año de publicación y su método. E = resultado en empleo materno, F = resultado en fertilidad.}
\vspace{6pt}
\hspace*{2.6cm}""" + linea_tiempo() + r"""
\par\vspace{14pt}""" + leyenda + r"""
\par\vspace{6pt}
{\footnotesize\textcolor{graytext}{\textbf{Se lee así:} hasta 2019 dominan el RD o IV por fecha de nacimiento y el DiD de dos grupos, casi siempre con censos y encuestas (salvo los nórdicos, que usan registros). Desde 2020 aparece el DiD escalonado o apilado con registros administrativos y nunca tratados como control. Los experimentos en América Latina empiezan en 2017.}}
\end{document}
"""


if __name__ == "__main__":
    for nombre_archivo, contenido in [("tabla_literatura.tex", tabla()),
                                      ("fichas_papers.tex", fichas()),
                                      ("mapa_literatura.tex", mapa())]:
        with open(os.path.join(AQUI, nombre_archivo), "w", encoding="utf-8") as f:
            f.write(contenido)
        print("escrito", nombre_archivo)
