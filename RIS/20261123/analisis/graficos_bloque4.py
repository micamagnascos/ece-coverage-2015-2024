# Bloque 4: orden de nacimiento (30)
exec(open('RIS/20261123/analisis/graficos_bloque2.py', encoding='utf-8').read().split("madres_e = serie")[0])
AMARILLO = '#eda100'
grafico([(serie(c, 'coefs_orden_extra', 'sa_w', 'tuvo_1ro'), 'Primer hijo', AZUL),
         (serie(c, 'coefs_orden_extra', 'sa_w', 'tuvo_2do'), 'Segundo hijo', NARANJA),
         (serie(c, 'coefs_orden_extra', 'sa_w', 'tuvo_3mas'), 'Tercero o más', AQUA)],
        100, 'Efecto en % de mujeres que tiene ese hijo ese año (pp)', g + 'orden_flujos',
        'Nacimientos por orden: tuvo su 1°, 2° o 3°+ hijo ese año (30)')
grafico([(serie(c, 'coefs_orden_extra', 'sa_w_1h14', 'ya_tuvo_2do'), 'Ya tuvo su 2° hijo (acumulado, 30)', AZUL),
         (serie(c16, 'coefs_fert_corregido', 'sa_w_h1', 'tuvo_hijo'), 'Tuvo un hijo ese año (flujo, 01 del 16/11)', NARANJA)],
        100, 'Efecto (pp)', g + 'orden_2do_acumulado',
        'Mujeres con exactamente 1 hijo antes de 2014: acumulado vs. flujo')
