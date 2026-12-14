# DPB mod 1.0.69: parte de HYPERCHARGE (CP) (Chaos Prison)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute unless entity @e[type=minecraft:ghast,tag=dke.f1gh,limit=1] run return run function dke:f1/a13_cancel
execute at @e[type=minecraft:ghast,tag=dke.f1gh] run particle minecraft:end_rod ~ ~1 ~ 1.5 1.5 1.5 0.02 2 force @a[distance=..96]
execute if score $t dke.f1 matches 241.. run function dke:f1/a13_start
