# elige color al azar: blanco, rosa, magenta, purpura oscuro, negro
execute store result score #rc dke.compat run random value 0..4
execute if score #rc dke.compat matches 0 run data modify storage dke:sp it set value "amethyst_shard"
execute if score #rc dke.compat matches 0 run data modify storage dke:sp cm set value 4210022
execute if score #rc dke.compat matches 1 run data modify storage dke:sp it set value "diamond"
execute if score #rc dke.compat matches 1 run data modify storage dke:sp cm set value 4210019
execute if score #rc dke.compat matches 2 run data modify storage dke:sp it set value "diamond"
execute if score #rc dke.compat matches 2 run data modify storage dke:sp cm set value 4210020
execute if score #rc dke.compat matches 3 run data modify storage dke:sp it set value "diamond"
execute if score #rc dke.compat matches 3 run data modify storage dke:sp cm set value 4210021
execute if score #rc dke.compat matches 4 run data modify storage dke:sp it set value "diamond"
execute if score #rc dke.compat matches 4 run data modify storage dke:sp cm set value 4210050
