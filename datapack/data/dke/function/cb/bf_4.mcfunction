execute if score @s dke.cbw matches 0 run playsound dke:cr.sonic_charging hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.cbw matches 1..35 run particle minecraft:electric_spark ~ ~0.9 ~ 0.5 0.7 0.5 0.3 2 force
execute if score @s dke.cbw matches 36 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1.0
execute if score @s dke.cbw matches 46 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.1
execute if score @s dke.cbw matches 56 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 0.9
execute if score @s dke.cbw matches 66 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.2
execute if score @s dke.cbw matches 76 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1.05
execute if score @s dke.cbw matches 86 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 0.95
execute if score @s dke.cbw matches 96 run playsound dke:cr.sonic_shot_final hostile @a[distance=..80] ~ ~ ~ 2 1.0
execute if score @s dke.cbw matches 40 run function dke:cb/s_sonic1
execute if score @s dke.cbw matches 48 run function dke:cb/s_sonic2
execute if score @s dke.cbw matches 60 run function dke:cb/s_sonic1
execute if score @s dke.cbw matches 68 run function dke:cb/s_sonic2
execute if score @s dke.cbw matches 80 run function dke:cb/s_sonic1
execute if score @s dke.cbw matches 88 run function dke:cb/s_sonic2
execute if score @s dke.cbw matches 100 run function dke:cb/s_sonic3
scoreboard players add @s dke.cbw 1
execute if score @s dke.cbw matches 110.. run scoreboard players set @s dke.cba 0
