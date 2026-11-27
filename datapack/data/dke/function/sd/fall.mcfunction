# Ultimate v133: estela en la punta inclinada. Antes v132: caida recta acelerada (1 a 4 pasos de 0,5 por tick) hasta que la punta toca el suelo. Ejecutor: global. Forzar: /function dke:force/soul_drill
scoreboard players set $ok dke.sd 0
function dke:sd/fall_step
execute if score $t dke.sd matches 4.. if score $ok dke.sd matches 0 run function dke:sd/fall_step
execute if score $t dke.sd matches 8.. if score $ok dke.sd matches 0 run function dke:sd/fall_step
execute if score $t dke.sd matches 12.. if score $ok dke.sd matches 0 run function dke:sd/fall_step
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] positioned ^ ^ ^12.9 run particle minecraft:soul_fire_flame ~ ~ ~ 0.3 1 0.3 0.02 4 force @a[distance=..128]
execute if score $t dke.sd matches 80.. if score $ok dke.sd matches 0 run function dke:sd/impact
