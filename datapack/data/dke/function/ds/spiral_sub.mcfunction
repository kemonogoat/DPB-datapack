# Un subpaso de la espiral (llamado 3 veces por spiral_tick). Solo mueve y deja rastro de particulas; el impacto/dano va una vez por tick
scoreboard players add $r dke.ds 11
scoreboard players add $angA dke.ds 51
scoreboard players remove $angB dke.ds 51
scoreboard players add $angB dke.ds 3600
scoreboard players operation $angA dke.ds %= $3600 dke.ds
scoreboard players operation $angB dke.ds %= $3600 dke.ds
execute as @e[type=minecraft:marker,tag=dke.ds.arma] store result entity @s Rotation[0] float 0.1 run scoreboard players get $angA dke.ds
execute as @e[type=minecraft:marker,tag=dke.ds.armb] store result entity @s Rotation[0] float 0.1 run scoreboard players get $angB dke.ds
execute store result storage dke:ds sp.r double 0.01 run scoreboard players get $r dke.ds
execute as @e[type=minecraft:marker,tag=dke.ds.ha,tag=dke.ds.spi,tag=!dke.ds.done] at @n[type=minecraft:marker,tag=dke.ds.arma] rotated as @n[type=minecraft:marker,tag=dke.ds.arma] run function dke:ds/spos with storage dke:ds sp
execute as @e[type=minecraft:marker,tag=dke.ds.hb,tag=dke.ds.spi,tag=!dke.ds.done] at @n[type=minecraft:marker,tag=dke.ds.armb] rotated as @n[type=minecraft:marker,tag=dke.ds.armb] run function dke:ds/spos with storage dke:ds sp
execute as @e[type=minecraft:marker,tag=dke.ds.spi,tag=!dke.ds.done] at @s run particle end_rod ~ ~1 ~ 0.3 0.8 0.3 0.05 3 force @a[distance=..200]
