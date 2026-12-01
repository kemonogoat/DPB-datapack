# Ultimate v163: ISLA JARDIN: tras el anillo, barrido por filas de toda la isla (x/z -138..138) para las columnas que el anillo se salto / ejecutor: servidor / forzar: function dke:isl/sweep_start
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.sw]
execute in minecraft:the_end run summon minecraft:marker -138 0 -138 {Tags:["dke.isl.sw"]}
scoreboard players set $st dke.isl 2
