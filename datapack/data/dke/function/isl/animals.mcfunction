# Ultimate v166: ISLA JARDIN: 5 vacas, 5 cerdos, 6 conejos, 5 ovejas y 5 gallinas al azar dentro de los pilares (radio 14..56) y 4 ranas en cada estanque; tag dke.isl.an / ejecutor: servidor / forzar: function dke:isl/animals
scoreboard players set #i dke.isl 26
function dke:isl/an_loop
execute in minecraft:the_end as @e[type=minecraft:sheep,tag=dke.isl.an] run function dke:isl/sheep_col
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.pd] at @s run function dke:isl/frogs
