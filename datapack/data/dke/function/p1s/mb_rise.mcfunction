# Ultimate v160: warden y wither flotan 3 bloques mirando al ojo / ejecutor: servidor (s3 ticks 1-39) / forzar: automatico
execute as @e[tag=dke.p1mb] at @s run tp @s ~ ~0.075 ~ facing entity @e[type=minecraft:item_display,tag=dke.p1star,limit=1] feet
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run particle minecraft:sculk_soul ~ ~1 ~ 0.6 1 0.6 0.02 2 force @a[distance=..200]
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run particle minecraft:smoke ~ ~1.5 ~ 0.6 1 0.6 0.02 4 force @a[distance=..200]
