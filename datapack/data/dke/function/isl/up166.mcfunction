# Ultimate v166: ISLA JARDIN: mundos con la isla de v164: anade 5 gallinas y 4 ranas en el estanque nuevo (dke.isl.p2), sin repetir los demas animales / ejecutor: servidor (isl/done con $up 1) / forzar: function dke:isl/up166
scoreboard players set $up dke.isl 0
scoreboard players set #i dke.isl 5
function dke:isl/an_loop
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.p2] at @s run function dke:isl/frogs
