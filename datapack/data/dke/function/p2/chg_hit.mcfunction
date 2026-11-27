# ejecutor: charge en su posicion. Explota en el suelo
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 1.6 0.8
playsound minecraft:block.fire.ambient hostile @a[distance=..48] ~ ~ ~ 1.5 0.6
particle minecraft:explosion ~ ~0.5 ~ 0.4 0.3 0.4 0 3 force @a[distance=..110]
execute if score @s dke.cgr matches 2 positioned over motion_blocking_no_leaves run function dke:p2/chg_land_2
execute if score @s dke.cgr matches 4 positioned over motion_blocking_no_leaves run function dke:p2/chg_land_4
execute if score @s dke.cgr matches 6 positioned over motion_blocking_no_leaves run function dke:p2/chg_land_6
kill @s
