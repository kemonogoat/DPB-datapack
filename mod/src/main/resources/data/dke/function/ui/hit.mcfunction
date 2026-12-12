# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ejecutor: jugador tocado por una espada (una vez por repeticion). 30 de dano player_attack
tag @s add dke.ui.hit
execute if entity @e[type=minecraft:ender_dragon,tag=dke.ui.mark,limit=1] run damage @s 30.0 minecraft:player_attack by @n[type=minecraft:ender_dragon,tag=dke.ui.mark]
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.ui.mark,limit=1] run damage @s 30.0 minecraft:player_attack
dpbvfx shape spark 1.4 0 FFFFFF 0,1,0
