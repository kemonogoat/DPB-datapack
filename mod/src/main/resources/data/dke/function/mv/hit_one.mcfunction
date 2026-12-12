# ejecutor: jugador golpeado por el dash del dragon
tag @s add dke.mvh
damage @s 16 minecraft:mob_attack by @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon]
playsound minecraft:entity.generic.explode hostile @a[distance=..40] ~ ~ ~ 2 1.2
particle minecraft:explosion ~ ~1 ~ 0.5 0.5 0.5 0 3 force @a[distance=..64]
execute facing entity @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] feet rotated ~180 0 run tp @s ^ ^0.6 ^5
