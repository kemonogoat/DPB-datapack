# Ultimate v163: ISLA JARDIN: pasto + 2 de tierra; glowstone al azar (3 % cerca de un centro de luz, 0,3 % fuera); hierba corta, flores y flores altas / ejecutor: servidor, en el aire sobre el suelo / forzar: function dke:isl/green
setblock ~ ~-1 ~ minecraft:grass_block
execute if block ~ ~-2 ~ minecraft:end_stone run setblock ~ ~-2 ~ minecraft:dirt
execute if block ~ ~-3 ~ minecraft:end_stone run setblock ~ ~-3 ~ minecraft:dirt
execute store result score #r dke.isl run random value 0..999
execute if score #r dke.isl matches 0..29 if entity @e[type=minecraft:marker,tag=dke.isl.lc,distance=..13] run return run setblock ~ ~-1 ~ minecraft:glowstone
execute if score #r dke.isl matches 0..2 run return run setblock ~ ~-1 ~ minecraft:glowstone
execute unless block ~ ~ ~ minecraft:air run return 0
execute if score #r dke.isl matches 100..399 run return run setblock ~ ~ ~ minecraft:short_grass
execute if score #r dke.isl matches 400..424 if block ~ ~1 ~ minecraft:air run return run function dke:isl/tall {b:"minecraft:tall_grass"}
execute if score #r dke.isl matches 425..519 run return run function dke:isl/flower
execute if score #r dke.isl matches 520..529 if block ~ ~1 ~ minecraft:air run return run function dke:isl/tall_flower
