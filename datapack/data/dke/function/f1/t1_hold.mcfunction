# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Marca fija (ya no sigue al jugador) durante la espera de 1 s antes del sonic boom
execute at @e[type=minecraft:marker,tag=dke.f1mark] run particle minecraft:sculk_soul ~ ~0.5 ~ 0.4 0.7 0.4 0.02 2 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark] run particle minecraft:sculk_charge_pop ~ ~0.5 ~ 0.4 0.7 0.4 0.02 2 force @a[distance=..96]
function dke:f1/tline