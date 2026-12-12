# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
particle minecraft:crit ~ ~ ~ 0.15 0.15 0.15 0.3 3 force @a[distance=..96]
scoreboard players add $l dke.f1 1
execute if score $l dke.f1 matches ..48 if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,distance=2..,limit=1] positioned ^ ^ ^2 run function dke:f1/crit_step
