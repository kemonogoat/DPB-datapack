execute unless score @s dke.pmh matches 0.. run return run tag @s add dke.pfd
scoreboard players operation @s dke.mt = $now dke.compat
scoreboard players operation @s dke.mt -= @s dke.pmh
scoreboard players operation #pfm dke.compat = @s dke.mt
scoreboard players operation #pfm dke.compat %= $40 dke.compat
execute unless score #pfm dke.compat matches 0 run return 0
scoreboard players operation @s dke.mt /= $40 dke.compat
execute at @s run function dke:music/rf_go
tag @s add dke.pfd
