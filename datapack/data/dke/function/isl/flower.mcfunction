# Ultimate v163: ISLA JARDIN: flor al azar (todas las flores pequenas del Overworld) / ejecutor: servidor, en el aire sobre el pasto / forzar: function dke:isl/flower
execute store result score #f dke.isl run random value 0..13
execute if score #f dke.isl matches 0 run setblock ~ ~ ~ minecraft:dandelion
execute if score #f dke.isl matches 1 run setblock ~ ~ ~ minecraft:poppy
execute if score #f dke.isl matches 2 run setblock ~ ~ ~ minecraft:blue_orchid
execute if score #f dke.isl matches 3 run setblock ~ ~ ~ minecraft:allium
execute if score #f dke.isl matches 4 run setblock ~ ~ ~ minecraft:azure_bluet
execute if score #f dke.isl matches 5 run setblock ~ ~ ~ minecraft:red_tulip
execute if score #f dke.isl matches 6 run setblock ~ ~ ~ minecraft:orange_tulip
execute if score #f dke.isl matches 7 run setblock ~ ~ ~ minecraft:white_tulip
execute if score #f dke.isl matches 8 run setblock ~ ~ ~ minecraft:pink_tulip
execute if score #f dke.isl matches 9 run setblock ~ ~ ~ minecraft:oxeye_daisy
execute if score #f dke.isl matches 10 run setblock ~ ~ ~ minecraft:cornflower
execute if score #f dke.isl matches 11 run setblock ~ ~ ~ minecraft:lily_of_the_valley
execute if score #f dke.isl matches 12 run setblock ~ ~ ~ minecraft:torchflower
execute if score #f dke.isl matches 13 run setblock ~ ~ ~ minecraft:pink_petals[flower_amount=4]
