# Ultimate v166: ISLA JARDIN: un animal al azar (por indice: 26-22 vaca, 21-17 cerdo, 16-11 conejo, 10-6 oveja, 5-1 gallina) / ejecutor: servidor / forzar: function dke:isl/animals
execute store result storage dke:isl t.a int 1 run random value 0..359
execute store result storage dke:isl t.r int 1 run random value 14..56
data modify storage dke:isl t.e set value "minecraft:chicken"
execute if score #i dke.isl matches 22.. run data modify storage dke:isl t.e set value "minecraft:cow"
execute if score #i dke.isl matches 17..21 run data modify storage dke:isl t.e set value "minecraft:pig"
execute if score #i dke.isl matches 11..16 run data modify storage dke:isl t.e set value "minecraft:rabbit"
execute if score #i dke.isl matches 6..10 run data modify storage dke:isl t.e set value "minecraft:sheep"
function dke:isl/an_loop_2
