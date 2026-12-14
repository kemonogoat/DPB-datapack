# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# VIRTUE v86: particulas que convergen hacia el centro de la figura (anillos que se cierran, como las de los cristales del Better End Island). Ciclo de 20 ticks mientras sale el laser. Ejecutor: marcador de la figura.
scoreboard players operation $mc dke.vrt = $t dke.vrt
scoreboard players remove $mc dke.vrt 41
scoreboard players operation $mc dke.vrt %= $20 dke.vrt
execute if score $mc dke.vrt matches 0 run function dke:vrt/conv_0
execute if score $mc dke.vrt matches 1 run function dke:vrt/conv_1
execute if score $mc dke.vrt matches 2 run function dke:vrt/conv_2
execute if score $mc dke.vrt matches 3 run function dke:vrt/conv_3
execute if score $mc dke.vrt matches 4 run function dke:vrt/conv_4
execute if score $mc dke.vrt matches 5 run function dke:vrt/conv_5
execute if score $mc dke.vrt matches 6 run function dke:vrt/conv_6
execute if score $mc dke.vrt matches 7 run function dke:vrt/conv_7
execute if score $mc dke.vrt matches 8 run function dke:vrt/conv_8
execute if score $mc dke.vrt matches 9 run function dke:vrt/conv_9
execute if score $mc dke.vrt matches 10 run function dke:vrt/conv_10
execute if score $mc dke.vrt matches 11 run function dke:vrt/conv_11
execute if score $mc dke.vrt matches 12 run function dke:vrt/conv_12
execute if score $mc dke.vrt matches 13 run function dke:vrt/conv_13
execute if score $mc dke.vrt matches 14 run function dke:vrt/conv_14
execute if score $mc dke.vrt matches 15 run function dke:vrt/conv_15
execute if score $mc dke.vrt matches 16 run function dke:vrt/conv_16
execute if score $mc dke.vrt matches 17 run function dke:vrt/conv_17
execute if score $mc dke.vrt matches 18 run function dke:vrt/conv_18
execute if score $mc dke.vrt matches 19 run function dke:vrt/conv_19
