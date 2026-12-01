# Ultimate v163: ISLA JARDIN: 6 filas por tick; al pasar x=138 termina (isl/done) / ejecutor: servidor / forzar: function dke:isl/sweep_start
scoreboard players set #k dke.isl 6
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.sw,limit=1] run function dke:isl/sw_rows
