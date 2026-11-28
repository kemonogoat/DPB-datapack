# Ejecutor: jugador tocado por una espada (una vez por repeticion). 30 de dano player_attack
tag @s add dke.ui.hit
execute if entity @e[type=minecraft:ender_dragon,tag=dke.ui.mark,limit=1] run damage @s 30.0 minecraft:player_attack by @n[type=minecraft:ender_dragon,tag=dke.ui.mark]
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.ui.mark,limit=1] run damage @s 30.0 minecraft:player_attack
particle minecraft:sweep_attack ~ ~1 ~ 0 0 0 0 1 force @a[distance=..96]
