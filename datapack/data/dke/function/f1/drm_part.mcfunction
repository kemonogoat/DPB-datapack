# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute at @e[type=minecraft:marker,tag=dke.f1drm] run particle minecraft:sculk_soul ~ ~0.4 ~ 0.3 0.5 0.3 0.02 2 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1drm] run particle minecraft:sculk_charge_pop ~ ~0.4 ~ 0.3 0.5 0.3 0.02 2 force @a[distance=..96]
