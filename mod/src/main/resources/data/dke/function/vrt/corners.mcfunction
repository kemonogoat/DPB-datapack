# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# v126 VIRTUE-V: animacion de particulas hacia abajo en las esquinas del cuadrado grande (t=41..100, mientras el beacon y la zona de dano estan activos). Ejecutor: global (llamado desde beam_v).
scoreboard players operation $mp dke.vrt = $t dke.vrt
scoreboard players remove $mp dke.vrt 41
scoreboard players operation $mp dke.vrt %= $20 dke.vrt
execute if score $mp dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_0
execute if score $mp dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_1
execute if score $mp dke.vrt matches 2 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_2
execute if score $mp dke.vrt matches 3 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_3
execute if score $mp dke.vrt matches 4 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_4
execute if score $mp dke.vrt matches 5 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_5
execute if score $mp dke.vrt matches 6 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_6
execute if score $mp dke.vrt matches 7 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_7
execute if score $mp dke.vrt matches 8 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_8
execute if score $mp dke.vrt matches 9 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_9
execute if score $mp dke.vrt matches 10 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_10
execute if score $mp dke.vrt matches 11 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_11
execute if score $mp dke.vrt matches 12 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_12
execute if score $mp dke.vrt matches 13 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_13
execute if score $mp dke.vrt matches 14 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_14
execute if score $mp dke.vrt matches 15 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_15
execute if score $mp dke.vrt matches 16 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_16
execute if score $mp dke.vrt matches 17 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_17
execute if score $mp dke.vrt matches 18 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_18
execute if score $mp dke.vrt matches 19 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/cdrop_19
