# Ultimate v163: ISLA JARDIN: un anillo de radio $r/2: N = 4*$r puntos (~0,8 bloques entre puntos), paso 360/N grados / ejecutor: servidor / forzar: function dke:isl/green
scoreboard players add $r dke.isl 1
execute store result storage dke:isl g.r double 0.5 run scoreboard players get $r dke.isl
scoreboard players operation #n dke.isl = $r dke.isl
scoreboard players operation #n dke.isl *= #4 dke.isl
scoreboard players set #a dke.isl 360000
scoreboard players operation #a dke.isl /= #n dke.isl
execute store result storage dke:isl g.a double 0.001 run scoreboard players get #a dke.isl
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.c,limit=1] at @s run function dke:isl/ring_go with storage dke:isl g
