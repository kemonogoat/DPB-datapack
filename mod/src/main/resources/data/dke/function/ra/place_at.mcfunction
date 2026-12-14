# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v93 RAIN AMETHYST (Prime, id 29): pone el marker del centro en el angulo $(y) y radio $(d) desde 0,0 y lo baja hasta el suelo (ra/ground). Ejecutor: global. Forzar: /function dke:force/rain_amethyst
$execute in minecraft:the_end positioned 0 80 0 rotated $(y) 0 positioned ^ ^ ^$(d) run summon minecraft:marker ~ ~ ~ {Tags:["dke.ra.c","dke.ra.cn"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.ra.cn] dke.rai = $rak dke.ra
scoreboard players set $rg dke.ra 60
execute as @e[type=minecraft:marker,tag=dke.ra.cn] at @s run function dke:ra/ground
tag @e[type=minecraft:marker,tag=dke.ra.cn] remove dke.ra.cn
