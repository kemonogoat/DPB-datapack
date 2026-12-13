# 100 hp acumulados: 10 s vulnerable
scoreboard players set @s dke.crs 2
scoreboard players set @s dke.crw 0
data modify entity @s Invulnerable set value 0b
kill @e[type=minecraft:marker,tag=dke.ls.p]
playsound minecraft:entity.witch.celebrate hostile @a[distance=..80] ~ ~ ~ 2 0.8
