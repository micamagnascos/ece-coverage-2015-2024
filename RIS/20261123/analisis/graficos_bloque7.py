# Bloque 7: heterogeneidad por superficie de la UV (35)
exec(open('RIS/20261123/analisis/graficos_bloque2.py', encoding='utf-8').read().split("madres_e = serie")[0])
for o, esc, ylab, nombre, tit in [
        ('tasa_matricula', 100, 'Efecto en la tasa de matrícula (pp)', 'sup_matricula', 'Matrícula según superficie de la UV (35)'),
        ('empleo_formal', 100, 'Efecto en empleo formal (pp)', 'sup_empleo', 'Empleo de las madres según superficie de la UV (35)'),
        ('ingreso_real', 1 / 1000, 'Efecto en ingreso con ceros (miles de $ al mes)', 'sup_ingreso', 'Ingreso de las madres según superficie de la UV (35)'),
        ('tuvo_hijo', 100, 'Efecto en tuvo un hijo ese año (pp)', 'sup_fertilidad', 'Fertilidad según superficie de la UV (35)')]:
    grafico([(serie(c, 'coefs_sup_extra', 'sa_w_supc', o), 'UV chicas (≤ 2,58 km², mediana 0,34)', AZUL),
             (serie(c, 'coefs_sup_extra', 'sa_w_supg', o), 'UV grandes (> 2,58 km², mediana 35)', NARANJA)],
            esc, ylab, g + nombre, tit)
