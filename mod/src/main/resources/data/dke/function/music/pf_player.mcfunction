# cada jugador entra en el fade en el siguiente limite de 2 s de SU pista (el clip pf_N es el tramo N de p1_pre con fade-out)
execute unless score @s dke.pmh matches 0.. run return run tag @s add dke.pfd
scoreboard players operation @s dke.mt = $now dke.compat
scoreboard players operation @s dke.mt -= @s dke.pmh
scoreboard players operation #pfm dke.compat = @s dke.mt
scoreboard players operation #pfm dke.compat %= $40 dke.compat
execute unless score #pfm dke.compat matches 0 run return 0
scoreboard players operation @s dke.mt /= $40 dke.compat
execute at @s run function dke:music/pf_go
tag @s add dke.pfd
