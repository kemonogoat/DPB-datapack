# ejecutor: emisor. 24 niveles (qt 1719..1975, v56: 1,5 s antes): cadencia, velocidad inicial y giro del emisor crecen exponencialmente
scoreboard players operation #sp dke.compat = $qt dke.compat
scoreboard players remove #sp dke.compat 1719
scoreboard players operation #spl dke.compat = #sp dke.compat
scoreboard players operation #spl dke.compat *= #24 dke.compat
scoreboard players operation #spl dke.compat /= #257 dke.compat
execute if score #spl dke.compat matches 0 run function dke:compat/sp_lv_0
execute if score #spl dke.compat matches 1 run function dke:compat/sp_lv_1
execute if score #spl dke.compat matches 2 run function dke:compat/sp_lv_2
execute if score #spl dke.compat matches 3 run function dke:compat/sp_lv_3
execute if score #spl dke.compat matches 4 run function dke:compat/sp_lv_4
execute if score #spl dke.compat matches 5 run function dke:compat/sp_lv_5
execute if score #spl dke.compat matches 6 run function dke:compat/sp_lv_6
execute if score #spl dke.compat matches 7 run function dke:compat/sp_lv_7
execute if score #spl dke.compat matches 8 run function dke:compat/sp_lv_8
execute if score #spl dke.compat matches 9 run function dke:compat/sp_lv_9
execute if score #spl dke.compat matches 10 run function dke:compat/sp_lv_10
execute if score #spl dke.compat matches 11 run function dke:compat/sp_lv_11
execute if score #spl dke.compat matches 12 run function dke:compat/sp_lv_12
execute if score #spl dke.compat matches 13 run function dke:compat/sp_lv_13
execute if score #spl dke.compat matches 14 run function dke:compat/sp_lv_14
execute if score #spl dke.compat matches 15 run function dke:compat/sp_lv_15
execute if score #spl dke.compat matches 16 run function dke:compat/sp_lv_16
execute if score #spl dke.compat matches 17 run function dke:compat/sp_lv_17
execute if score #spl dke.compat matches 18 run function dke:compat/sp_lv_18
execute if score #spl dke.compat matches 19 run function dke:compat/sp_lv_19
execute if score #spl dke.compat matches 20 run function dke:compat/sp_lv_20
execute if score #spl dke.compat matches 21 run function dke:compat/sp_lv_21
execute if score #spl dke.compat matches 22 run function dke:compat/sp_lv_22
execute if score #spl dke.compat matches 23 run function dke:compat/sp_lv_23
scoreboard players operation #spm dke.compat = $qt dke.compat
scoreboard players operation #spm dke.compat %= #spi dke.compat
execute if score #spm dke.compat matches 0 run function dke:compat/sp_beam
