# Ultimate v169: ISLA JARDIN: banco si hay sitio: orientacion al azar (b0/b1 a lo largo de X, b2/b3 a lo largo de Z), 4 bloques sobre pasto / ejecutor: servidor, en el suelo / forzar: function dke:isl/bn0 (bn1, bn2, bn3)
execute store result score #f dke.isl run random value 0..3
execute if score #f dke.isl matches 0..1 unless function dke:isl/bn_okx run return 0
execute if score #f dke.isl matches 2..3 unless function dke:isl/bn_okz run return 0
execute if score #f dke.isl matches 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.isl.dc","dke.isl.b0"]}
execute if score #f dke.isl matches 1 run summon minecraft:marker ~ ~ ~ {Tags:["dke.isl.dc","dke.isl.b1"]}
execute if score #f dke.isl matches 2 run summon minecraft:marker ~ ~ ~ {Tags:["dke.isl.dc","dke.isl.b2"]}
execute if score #f dke.isl matches 3 run summon minecraft:marker ~ ~ ~ {Tags:["dke.isl.dc","dke.isl.b3"]}
scoreboard players add #ok dke.isl 1
execute as @e[type=minecraft:marker,tag=dke.isl.dc,distance=..0.5,limit=1] run function dke:isl/dc_build
