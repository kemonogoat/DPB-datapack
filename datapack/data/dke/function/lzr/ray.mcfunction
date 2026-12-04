# Recursivo: avanza 1 bloque por paso hasta llegar a la zona marcada (max 220). Solo particulas; no daña ni toca entidades.
scoreboard players add $n dke.lzr 1
particle dust{color:[1.000,0.075,0.973],scale:1} ~ ~ ~ .3 .3 .3 0 2 force @a[distance=..64]
particle electric_spark ~ ~ ~ .3 .3 .3 0 1 force @a[distance=..128]
execute if predicate true_ending:chance/2_percent run particle dragon_breath ~ ~ ~ .3 .3 .3 .1 1 force @a[distance=..128]
execute if predicate true_ending:chance/50_percent run particle end_rod ^ ^ ^ ^ ^ ^10000000000000000000000 0.0000000000000000000009 0 force @a[distance=..256]
execute if entity @e[type=minecraft:marker,tag=dke.lzr.zone,distance=..1.2,limit=1] run return run function dke:lzr/hit
execute unless score $n dke.lzr matches 220.. positioned ^ ^ ^1 run function dke:lzr/ray
