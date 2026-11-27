execute as @e[type=minecraft:marker,tag=dke.f1rm] at @s positioned ~ ~0.3 ~ rotated 0 -90 run function dke:f1/sonic_start
kill @e[type=minecraft:marker,tag=dke.f1rm]
tag @a remove dke.f1ts
