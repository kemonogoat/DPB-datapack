# Ultimate v1: rayos ambientales (cada segundo, tirada). Solo durante la raid (poco comunes) y en Chaos Prison con la vida del dragon <= 50 %
execute unless score 20tick trueEnding_clock matches 1 run return 0
scoreboard players set $storm dke.compat 0
execute if score $rd dke.raid matches 1 run scoreboard players set $storm dke.compat 1
scoreboard players set $sh dke.compat 99999
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1},limit=1] store result score $sh dke.compat run data get entity @s Health 1
execute if score $sh dke.compat matches ..512 run scoreboard players set $storm dke.compat 2
execute if score $storm dke.compat matches 0 run return 0
execute store result score $sr dke.compat run random value 1..100
execute if score $storm dke.compat matches 1 if score $sr dke.compat matches ..7 run function dke:fx/storm_bolt
execute if score $storm dke.compat matches 2 if score $sr dke.compat matches ..13 run function dke:fx/storm_bolt
execute if score $storm dke.compat matches 2 if score $sr dke.compat matches 14..24 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.lightning_bolt.thunder weather @s ~ ~ ~ 0.5 0.55
