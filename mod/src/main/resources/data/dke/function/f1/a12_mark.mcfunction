# DPB mod 1.0.69: parte de CREEPER MARK (Chaos Prison)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute as @e[type=minecraft:marker,tag=dke.f1smk] at @a[tag=dke.f1ds,limit=1] positioned over motion_blocking run tp @s ~ ~ ~
execute at @e[type=minecraft:marker,tag=dke.f1smk] run particle minecraft:large_smoke ~ ~0.3 ~ 0.4 0.2 0.4 0.02 5 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1smk] run particle minecraft:smoke ~ ~1 ~ 0.3 0.8 0.3 0.02 4 force @a[distance=..96]
