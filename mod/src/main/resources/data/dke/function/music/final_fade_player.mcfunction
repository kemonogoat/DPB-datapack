scoreboard players operation @s dke.mt = $now dke.compat
scoreboard players operation @s dke.mt -= @s dke.mf
scoreboard players operation @s dke.mt %= $40 dke.compat
execute if score @s dke.mt matches 0 run function dke:music/final_fade_go
