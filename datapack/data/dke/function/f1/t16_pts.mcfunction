# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Puntos de impacto de los otros 6 sonic booms (vertical), alrededor del marcador del jugador. Ejecutor: cristal
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_soul ~ ~-8.5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_charge_pop ~ ~-8.5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_soul ~ ~-5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_charge_pop ~ ~-5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_soul ~ ~-2.5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_charge_pop ~ ~-2.5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_soul ~ ~2.5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_charge_pop ~ ~2.5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_soul ~ ~5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_charge_pop ~ ~5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_soul ~ ~8.5 ~ 0 0 0 0 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run particle minecraft:sculk_charge_pop ~ ~8.5 ~ 0 0 0 0 1 force @a[distance=..96]
