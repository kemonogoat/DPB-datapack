# cada 2 llegadas se anade un beacon fijo al pilar central (max 60); el pilar se ensancha con la acumulacion
scoreboard players operation #pm dke.compat = #pil dke.compat
scoreboard players operation #pm dke.compat %= #2 dke.compat
execute unless score #pm dke.compat matches 0 run return 0
execute if score #pc dke.compat matches 60.. run return 0
scoreboard players add #pc dke.compat 1
execute if score #pc dke.compat matches ..19 run data modify storage dke:sp w set value "1.4"
execute if score #pc dke.compat matches 20..39 run data modify storage dke:sp w set value "2.2"
execute if score #pc dke.compat matches 40.. run data modify storage dke:sp w set value "3.0"
function dke:compat/sp_col
execute positioned 0 ~ 0 run function dke:compat/sp_sump with storage dke:sp
