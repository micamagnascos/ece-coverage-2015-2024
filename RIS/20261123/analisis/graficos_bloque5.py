# Bloque 5: efecto en las UV vecinas (31) vs efecto directo (02, 03)
exec(open('RIS/20261123/analisis/graficos_bloque2.py', encoding='utf-8').read().split("madres_e = serie")[0])
grafico([(serie(c16, 'coefs_pe_corregido', 'sa_w', 'tasa_matricula'), 'UV que recibe el jardín (efecto directo, 03)', AZUL),
         (serie(c, 'coefs_vec_extra', 'sa_vec', 'tasa_matricula'), 'UV vecina sin jardín (31)', NARANJA)],
        100, 'Efecto en la tasa de matrícula (pp)', g + 'vec_matricula',
        'Matrícula: UV que recibe el jardín vs. UV vecinas (03 y 31)')
grafico([(serie(c16, 'coefs_lab_corregido', 'sa_w', 'empleo_formal'), 'UV que recibe el jardín (efecto directo, 02)', AZUL),
         (serie(c, 'coefs_vec_extra', 'sa_vec', 'empleo_formal'), 'UV vecina sin jardín (31)', NARANJA)],
        100, 'Efecto en empleo formal de las madres (pp)', g + 'vec_empleo',
        'Empleo de las madres: UV que recibe el jardín vs. UV vecinas (02 y 31)')
grafico([(serie(c16, 'coefs_lab_corregido', 'sa_w', 'ingreso_real'), 'UV que recibe el jardín (efecto directo, 02)', AZUL),
         (serie(c, 'coefs_vec_extra', 'sa_vec', 'ingreso_real'), 'UV vecina sin jardín (31)', NARANJA)],
        1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', g + 'vec_ingreso',
        'Ingreso de las madres: UV que recibe el jardín vs. UV vecinas (02 y 31)')
