# Ultimate v160: mientras se les saca el fragmento/la estrella tiemblan y sueltan particulas / ejecutor: servidor (s3 ticks 40-79) / forzar: automatico
scoreboard players operation #m dke.p1s = $p1i dke.p1s
scoreboard players operation #m dke.p1s %= $2 dke.p1s
execute if score #m dke.p1s matches 0 as @e[tag=dke.p1mb] at @s run tp @s ~0.12 ~ ~0.12
execute if score #m dke.p1s matches 1 as @e[tag=dke.p1mb] at @s run tp @s ~-0.12 ~ ~-0.12
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run particle minecraft:sculk_soul ~ ~1.6 ~ 0.4 0.6 0.4 0.08 4 force @a[distance=..200]
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run particle minecraft:sculk_charge_pop ~ ~1.6 ~ 0.5 0.6 0.5 0.03 3 force @a[distance=..200]
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run particle minecraft:soul_fire_flame ~ ~2.2 ~ 0.5 0.6 0.5 0.05 4 force @a[distance=..200]
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run particle minecraft:large_smoke ~ ~2.2 ~ 0.5 0.6 0.5 0.03 2 force @a[distance=..200]
