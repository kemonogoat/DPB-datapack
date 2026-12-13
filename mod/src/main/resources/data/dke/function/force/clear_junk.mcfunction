# DPB mod 1.0.2g: borra TODA la basura cerca de la fuente y por la isla del End tras un reinicio: cualquier entidad menos jugadores, cristales del End, marcadores, el dragon, los animales/peces de la isla (dke.isl.an) y las perlas de invocacion (dke.si.pl); los hostiles se mandan al vacio (sin botin). Se repite a los 2 s y a los 10 s (lo que suelta el reinicio) / ejecutor: cualquiera (lo llama force/end_reset) / forzar: function dke:force/clear_junk
# DPB mod 1.0.56: respeta la invocacion en curso (dke.si: huevo, interaccion, centro); antes la limpieza de los 10 s tras /dpb reset borraba el huevo si ya se habian cogido las perlas y la invocacion se quedaba solo con los dragones / ejecutor: cualquiera / forzar: function dke:force/clear_junk
execute in minecraft:the_end as @e[type=#dke:hostile_junk,x=0,y=64,z=0,distance=..300] run tp @s ~ -200 ~
execute in minecraft:the_end run kill @e[x=0,y=64,z=0,distance=..300,type=!minecraft:player,type=!minecraft:end_crystal,type=!minecraft:marker,type=!minecraft:ender_dragon,tag=!dke.isl.an,tag=!dke.si.pl,tag=!dke.si,tag=!dke.isl]
# DPB mod 1.0.6: magma/lava de ruedas y discos: vuelve el bloque original ya, y fuera sus marcadores
dpbhook tempblock clear
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.edh.mg]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.fdk.rb]
