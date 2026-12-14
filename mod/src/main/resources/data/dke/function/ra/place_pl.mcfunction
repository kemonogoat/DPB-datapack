# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v94: pone el centro 1 en la X/Z del jugador mas cercano y lo baja hasta el suelo (ra/ground). Ejecutor: dragon, posicion = jugador objetivo. Forzar: /function dke:force/rain_amethyst
summon minecraft:marker ~ ~1 ~ {Tags:["dke.ra.c","dke.ra.cn"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.ra.cn] dke.rai = $rak dke.ra
scoreboard players set $rg dke.ra 60
execute as @e[type=minecraft:marker,tag=dke.ra.cn] at @s run function dke:ra/ground
tag @e[type=minecraft:marker,tag=dke.ra.cn] remove dke.ra.cn
