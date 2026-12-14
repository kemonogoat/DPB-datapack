# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v202: 40 de dano (player_attack, del dragon) al jugador en el camino del disco, una vez por viaje / ejecutor: jugador / forzar: /function dke:force/obsidian_disk
tag @s add dke.osl.hit
execute if entity @n[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon] run damage @s 40 minecraft:player_attack by @n[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon]
execute unless entity @n[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon] run damage @s 40 minecraft:player_attack
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..32] ~ ~ ~ 2 0.6
playsound minecraft:entity.player.attack.strong hostile @a[distance=..32] ~ ~ ~ 2 0.7
particle minecraft:sweep_attack ~ ~1 ~ 0.3 0.3 0.3 0 4 force @a[distance=..64]
particle minecraft:damage_indicator ~ ~1 ~ 0.3 0.4 0.3 0.2 10 force @a[distance=..64]
