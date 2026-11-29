# Ultimate v160: warden y wither se deshacen en particulas (sin botin: se mueven abajo y se quitan) / ejecutor: servidor (s3 tick 80) / forzar: automatico
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run particle minecraft:sculk_soul ~ ~1.5 ~ 0.8 1.4 0.8 0.15 120 force @a[distance=..200]
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run particle minecraft:sculk_charge_pop ~ ~1.5 ~ 0.8 1.4 0.8 0.1 60 force @a[distance=..200]
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run particle minecraft:poof ~ ~1.5 ~ 0.8 1.4 0.8 0.05 40 force @a[distance=..200]
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run particle minecraft:large_smoke ~ ~2 ~ 1 1.5 1 0.1 100 force @a[distance=..200]
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run particle minecraft:soul_fire_flame ~ ~2 ~ 1 1.5 1 0.1 60 force @a[distance=..200]
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run particle minecraft:poof ~ ~2 ~ 1 1.5 1 0.05 40 force @a[distance=..200]
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run playsound minecraft:entity.warden.dig hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8 0.3
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run playsound minecraft:entity.wither_skeleton.death hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.5 0.3
execute as @e[tag=dke.p1mb] at @s run tp @s ~ -200 ~
kill @e[tag=dke.p1mb]
