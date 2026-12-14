# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# DPB mod 1.0.33: golpe con un zap de lineas en vez de chispas. Ejecutor: jugador tocado. Forzar: /dpb attack ugly_impact
# Ejecutor: jugador tocado por una espada (una vez por repeticion). 30 de dano player_attack
tag @s add dke.ui.hit
execute if entity @e[type=minecraft:ender_dragon,tag=dke.ui.mark,limit=1] run damage @s 30.0 minecraft:player_attack by @n[type=minecraft:ender_dragon,tag=dke.ui.mark]
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.ui.mark,limit=1] run damage @s 30.0 minecraft:player_attack
dpbvfx lines zap ~ ~1 ~ 0.4 0 FF2E4D 8
