execute unless score @s dke.ma matches 0.. run return run function dke:music/amb_start
scoreboard players operation @s dke.mt = $now dke.compat
scoreboard players operation @s dke.mt -= @s dke.ma
execute if score @s dke.mt matches 909.. run function dke:music/amb_start
