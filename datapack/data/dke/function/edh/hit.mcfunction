# Ultimate v211: EYE DASH: dano de la rueda (player_attack, del dragon) / ejecutor: jugador / forzar: /function dke:force/eye_dash
tag @s add dke.edh.ph
$execute if entity @n[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon] run damage @s $(d) minecraft:player_attack by @n[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon]
$execute unless entity @n[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon] run damage @s $(d) minecraft:player_attack
playsound minecraft:entity.player.attack.strong hostile @a[distance=..32] ~ ~ ~ 2 0.6
playsound minecraft:entity.player.attack.crit hostile @a[distance=..32] ~ ~ ~ 2 0.8
particle minecraft:crit ~ ~1 ~ 0.4 0.5 0.4 0.4 25 force @a[distance=..64]
