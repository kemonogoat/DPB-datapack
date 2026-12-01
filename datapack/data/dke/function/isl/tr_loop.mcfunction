# Ultimate v163: ISLA JARDIN: un intento de arbol al azar / ejecutor: servidor / forzar: function dke:isl/trees
execute store result storage dke:isl t.a int 1 run random value 0..359
execute store result storage dke:isl t.r int 1 run random value 78..122
execute store result score #f dke.isl run random value 0..3
data modify storage dke:isl t.f set value "minecraft:oak"
execute if score #f dke.isl matches 1 run data modify storage dke:isl t.f set value "minecraft:fancy_oak"
execute if score #f dke.isl matches 2 run data modify storage dke:isl t.f set value "minecraft:spruce"
execute if score #f dke.isl matches 3 run data modify storage dke:isl t.f set value "minecraft:mega_spruce"
function dke:isl/tr_at with storage dke:isl t
scoreboard players remove #i dke.isl 1
execute if score #i dke.isl matches 1.. run function dke:isl/tr_loop
