# Ultimate v213: polvo que levanta la rueda al girar en el sitio (detras, a ras de suelo) y chispas electricas / ejecutor: rueda (posicion = detras de la rueda, en el suelo) / forzar: /function dke:force/eye_dash
particle minecraft:cloud ~ ~0.2 ~ 0.6 0.1 0.6 0.03 2 force @a[distance=..96]
particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~0.2 ~ 0.6 0.2 0.6 0.2 3 force @a[distance=..96]
particle minecraft:electric_spark ~ ~1 ~ 0.8 0.6 0.8 0.3 2 force @a[distance=..96]
