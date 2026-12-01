# Ultimate v163: ISLA JARDIN: flor alta al azar (girasol, lila, rosal, peonia) / ejecutor: servidor, en el aire sobre el pasto / forzar: function dke:isl/tall_flower
execute store result score #f dke.isl run random value 0..3
execute if score #f dke.isl matches 0 run function dke:isl/tall {b:"minecraft:sunflower"}
execute if score #f dke.isl matches 1 run function dke:isl/tall {b:"minecraft:lilac"}
execute if score #f dke.isl matches 2 run function dke:isl/tall {b:"minecraft:rose_bush"}
execute if score #f dke.isl matches 3 run function dke:isl/tall {b:"minecraft:peony"}
