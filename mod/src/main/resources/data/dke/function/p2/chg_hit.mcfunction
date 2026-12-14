# DPB mod 1.0.69: parte de ABYSSAL CHARGES (Prime)
# ejecutor: charge en su posicion. Explota en el suelo
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 1.6 0.8
playsound minecraft:block.fire.ambient hostile @a[distance=..48] ~ ~ ~ 1.5 0.6
particle minecraft:explosion ~ ~0.5 ~ 0.4 0.3 0.4 0 3 force @a[distance=..110]
execute if score @s dke.cgr matches 2 positioned over motion_blocking_no_leaves run function dke:p2/chg_land_2
execute if score @s dke.cgr matches 4 positioned over motion_blocking_no_leaves run function dke:p2/chg_land_4
execute if score @s dke.cgr matches 6 positioned over motion_blocking_no_leaves run function dke:p2/chg_land_6
# Ultimate v118: estallido, onda y borra la marca de impacto mas cercana. Forzar: /function dke:p2/chg_go (como dragon: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_go)
execute store result storage dke:chg fx.r int 1 run scoreboard players get @s dke.cgr
execute positioned over motion_blocking_no_leaves run function dke:p2/chg_boom with storage dke:chg fx
kill @e[type=minecraft:marker,tag=dke.chg.w,distance=..10,sort=nearest,limit=1]
kill @s
