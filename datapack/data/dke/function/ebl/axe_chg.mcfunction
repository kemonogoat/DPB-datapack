# Ultimate v106: carga del hacha (121..159, cada 2 ticks): particulas que convergen hacia la cabeza del hacha y brillo que crece. Ejecutor: marcador C. Forzar: /function dke:force/ender_blade
particle minecraft:portal ~ ~4.5 ~ 1.6 1.6 1.6 0.6 6 force @a[distance=..96]
particle minecraft:reverse_portal ~ ~4.5 ~ 0.4 0.4 0.4 0.02 2 force @a[distance=..96]
execute if score $t dke.ebl matches 140.. run particle minecraft:end_rod ~ ~4.5 ~ 0.5 0.5 0.5 0.02 2 force @a[distance=..96]
execute if score $t dke.ebl matches 150.. run particle minecraft:electric_spark ~ ~4.5 ~ 0.6 0.6 0.6 0.3 4 force @a[distance=..96]
