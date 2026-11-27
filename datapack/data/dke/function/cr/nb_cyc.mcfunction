# aura morada de la carga
execute positioned ~ ~4.5 ~ run particle minecraft:dragon_breath ~ ~ ~ 0.6 0.6 0.6 0.02 3 force
execute positioned ~ ~4.5 ~ run particle minecraft:dust{color:[0.6,0.1,0.9],scale:1.6} ~ ~ ~ 0.9 0.9 0.9 0 4 force
execute if score @s dke.crw matches 220 run function dke:cr/nb_wither
execute if score @s dke.crw matches 360 run function dke:cr/nb_wither
execute if score @s dke.crw matches 500 run function dke:cr/nb_wither
execute if score @s dke.crw matches 640 run function dke:cr/nb_wither
execute if score @s dke.crw matches 780 run function dke:cr/nb_wither
