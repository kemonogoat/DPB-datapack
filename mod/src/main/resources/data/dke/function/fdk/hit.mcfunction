# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: golpe del disco: 40 de dano player_attack (del dragon si esta), una vez por viaje (tag dke.fdk.hit) / ejecutor: jugador / forzar: /function dke:force/furious_disk
tag @s add dke.fdk.hit
execute if entity @n[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon] run damage @s 40 minecraft:player_attack by @n[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon]
execute unless entity @n[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon] run damage @s 40 minecraft:player_attack
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..32] ~ ~ ~ 2 0.6
playsound minecraft:entity.player.attack.strong hostile @a[distance=..32] ~ ~ ~ 2 0.7
particle minecraft:sweep_attack ~ ~1 ~ 0.3 0.3 0.3 0 4 force @a[distance=..64]
particle minecraft:damage_indicator ~ ~1 ~ 0.3 0.4 0.3 0.2 10 force @a[distance=..64]
