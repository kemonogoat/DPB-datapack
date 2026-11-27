# ejecutor: pivote. Ultimos 5 s (qt 1876..1975): 12 ojos giran alrededor del pilar, cada vez mas rapido y mas cerca, hasta fundirse
scoreboard players operation #el dke.compat = $qt dke.compat
scoreboard players remove #el dke.compat 1876
scoreboard players operation #el dke.compat /= #5 dke.compat
execute if score #el dke.compat matches 0 run function dke:compat/sp_el_0
execute if score #el dke.compat matches 1 run function dke:compat/sp_el_1
execute if score #el dke.compat matches 2 run function dke:compat/sp_el_2
execute if score #el dke.compat matches 3 run function dke:compat/sp_el_3
execute if score #el dke.compat matches 4 run function dke:compat/sp_el_4
execute if score #el dke.compat matches 5 run function dke:compat/sp_el_5
execute if score #el dke.compat matches 6 run function dke:compat/sp_el_6
execute if score #el dke.compat matches 7 run function dke:compat/sp_el_7
execute if score #el dke.compat matches 8 run function dke:compat/sp_el_8
execute if score #el dke.compat matches 9 run function dke:compat/sp_el_9
execute if score #el dke.compat matches 10 run function dke:compat/sp_el_10
execute if score #el dke.compat matches 11 run function dke:compat/sp_el_11
execute if score #el dke.compat matches 12 run function dke:compat/sp_el_12
execute if score #el dke.compat matches 13 run function dke:compat/sp_el_13
execute if score #el dke.compat matches 14 run function dke:compat/sp_el_14
execute if score #el dke.compat matches 15 run function dke:compat/sp_el_15
execute if score #el dke.compat matches 16 run function dke:compat/sp_el_16
execute if score #el dke.compat matches 17 run function dke:compat/sp_el_17
execute if score #el dke.compat matches 18 run function dke:compat/sp_el_18
execute if score #el dke.compat matches 19 run function dke:compat/sp_el_19
function dke:compat/sp_eyes with storage dke:sp
execute if score $qt dke.compat matches 1960.. run particle minecraft:end_rod ~ ~14 ~ 1 8 1 0.05 6 force @a[distance=..150]
