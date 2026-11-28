# Ejecutor: jugador alcanzado por el tajo (una vez por tajo).
tag @s add dke.eb.hit
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run damage @s 15.0 minecraft:mob_attack by @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon]
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run damage @s 15.0 minecraft:mob_attack
particle minecraft:sweep_attack ~ ~1 ~ 0 0 0 0 1 force @a[distance=..96]
