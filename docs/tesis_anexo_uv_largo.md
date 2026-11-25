# Anexo X. Asignación de la unidad vecinal de residencia (versión larga)

Este anexo describe cómo se ubica a cada mujer, en cada año entre 2014 y 2024, en una unidad vecinal con los límites de 2024. Esta asignación define el tratamiento: una mujer está tratada desde el año en que se abre el primer jardín público en la UV de 2024 en la que vive.

## X.1. Fuentes y problema

La asignación combina dos fuentes. La primera es la cartografía del RSH, que registra para cada persona el identificador de la UV en la que vive ese año. Se usa el corte de diciembre de cada año (junio en 2017). La segunda son los mapas de UV de cada año, que asignan a cada identificador un polígono. Cada polígono se asigna a la UV de 2024 con la que comparte la mayor superficie.

Si los identificadores del RSH coincidieran con los de los mapas en todos los años, bastaría con unir ambas fuentes. Esto ocurre solo desde 2022. Antes de 2022, los identificadores del RSH no coinciden con los de los mapas, y el Ministerio no cuenta con una tabla oficial de equivalencias. El problema está en el identificador de la UV, no en la ubicación de las personas: el RSH sigue registrando en qué UV vive cada persona, pero con un identificador que no se puede unir directamente al mapa.

## X.2. Años 2022 a 2024: asignación directa

Entre 2022 y 2024, el identificador de cada persona en el RSH se une con el mapa de UV de ese año y, a través de él, con la UV de 2024. Estas asignaciones son el punto de partida para los años anteriores.

## X.3. Años 2016 a 2021: asignación hacia atrás

Para los años anteriores a 2022, la correspondencia se construye hacia atrás, un año a la vez. La idea es que la mayoría de las personas no se muda de un año a otro. Por lo tanto, si se sabe a qué UV de 2024 corresponde cada persona en el año siguiente, se puede inferir a qué UV de 2024 corresponde cada identificador del año actual.

El procedimiento para cada año *t*, desde 2021 hasta 2016, es el siguiente:

1. Se toma a todas las personas registradas en el RSH en *t* y en *t*+1.
2. A cada persona se le asigna la UV de 2024 que corresponde a su identificador en *t*+1. Para *t* = 2021, esa UV viene de la asignación directa de 2022. Para los años anteriores, viene del paso previo de este mismo procedimiento.
3. Para cada identificador de *t*, se cuenta cuántas de sus personas están en cada UV de 2024 en *t*+1.
4. El identificador se asigna a la UV de 2024 que concentra más personas.

Por ejemplo, si el identificador A tiene 10 personas en 2021 y, en 2022, 8 de ellas viven en la UV 105 y 2 en la UV 107, el identificador A de 2021 se asigna a la UV 105. Las dos personas que viven en la UV 107 en 2022 se cuentan como mudanzas entre 2021 y 2022.

Cada identificador se clasifica según la proporción de sus personas que concentra la UV ganadora:

- **Claro**: la UV ganadora concentra al menos 70% de las personas.
- **Dividido**: las dos UV más frecuentes suman al menos 70% y la segunda concentra al menos 20%. Corresponde a un área que en 2024 se reparte entre dos UV.
- **Ambiguo**: el resto.

En los tres casos, el identificador se asigna a la UV ganadora. La clasificación sirve para medir la calidad de la asignación. La Tabla X.1 muestra el número de identificadores de cada tipo.

**Tabla X.1. Identificadores de UV del RSH según la calidad de la asignación**

| Año | Claro | Ambiguo | Dividido |
|---|---|---|---|
| 2016–2019 | ~6.800 | 10–40 en total (ambiguo + dividido) | |
| 2020 | 6.700 | 196 | 16 |
| 2021 | 5.500 | 900 | ~500 |

*Nota*: entre 2022 y 2024 todos los identificadores se asignan directamente. Las cifras son aproximadas.

Entre 2016 y 2020, casi todos los identificadores tienen una UV ganadora clara. En 2021, cerca de 20% de los identificadores es ambiguo o dividido. Esto refleja que algunas UV se dividen entre 2021 y 2022: un área que en 2021 tenía un solo identificador corresponde en 2024 a dos o más UV. Ninguna correspondencia entre identificadores resuelve este caso, porque todas las personas con el mismo identificador reciben la misma UV.

## X.4. Años 2014 y 2015

En 2014 y 2015 los registros de las mujeres provienen de la Ficha de Protección Social, que no registra la UV de forma confiable. En esos años se asigna a cada mujer la UV de 2016 que le corresponde según el procedimiento anterior. En consecuencia, las mujeres que no están en el RSH en 2016 no tienen UV en 2014 y 2015, y las mudanzas entre 2014 y 2016 no se observan.

## X.5. Validación

Se usan dos indicadores para evaluar la asignación. El primero es la proporción de mujeres que cambia de UV de 2024 respecto de su observación anterior. Si la asignación hacia atrás asignara mal los identificadores, aparecerían mudanzas que no ocurrieron. El segundo es, entre las mujeres que cambian de UV, la proporción que mantiene el mismo identificador en el RSH. Una mujer que no cambió de identificador no debería cambiar de UV.

Entre 2017 y 2024, salvo en 2022, entre 4% y 9% de las mujeres cambia de UV cada año. Entre las que cambian, solo entre 0% y 1% mantiene su identificador (4% en 2022). Es decir, casi todos los cambios de UV corresponden a un cambio registrado en el RSH.

La excepción es 2022, cuando 23% de las mujeres cambia de UV. Ese año coinciden dos cosas: un cambio en los identificadores del RSH (30% de las mujeres cambia de identificador, frente a menos de 10% en los demás años) y el paso de la asignación hacia atrás a la asignación directa. Parte de ese salto corresponde a mujeres de identificadores de 2021 divididos o ambiguos, que en 2016–2021 quedan asignadas a la UV ganadora aunque vivan en el área de la otra. La proporción de mujeres que cambia de UV en 2022 es similar en las UV tratadas (25,9%) y en las de control (26,3%), por lo que este salto no distingue a los dos grupos.

## X.6. Limitaciones

La asignación tiene dos limitaciones. Primero, en los identificadores de 2021 que se dividen, las mujeres que viven en el área perdedora quedan asignadas a una UV vecina entre 2016 y 2021, y su tratamiento puede estar mal asignado en esos años. Si este error no depende del tratamiento, atenúa los efectos estimados. Segundo, en 2014 y 2015 la UV de cada mujer es la de 2016, por lo que las mujeres que salen del registro antes de 2016 no aparecen en esos años.
