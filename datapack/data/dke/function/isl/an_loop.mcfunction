# Ultimate v163: ISLA JARDIN: un animal al azar (por indice: 21-17 vaca, 16-12 cerdo, 11-6 conejo, 5-1 oveja) / ejecutor: servidor / forzar: function dke:isl/animals
execute store result storage dke:isl t.a int 1 run random value 0..359
execute store result storage dke:isl t.r int 1 run random value 14..56
data modify storage dke:isl t.e set value "minecraft:sheep"
execute if score #i dke.isl matches 17.. run data modify storage dke:isl t.e set value "minecraft:cow"
execute if score #i dke.isl matches 12..16 run data modify storage dke:isl t.e set value "minecraft:pig"
execute if score #i dke.isl matches 6..11 run data modify storage dke:isl t.e set value "minecraft:rabbit"
function dke:isl/an_at with storage dke:isl t
scoreboard players remove #i dke.isl 1
execute if score #i dke.isl matches 1.. run function dke:isl/an_loop
