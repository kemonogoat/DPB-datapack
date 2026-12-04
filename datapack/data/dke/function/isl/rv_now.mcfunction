# Ultimate v172: RIO: macro m: dibuja/quita el rio guardado entero en este tick (river_new quita asi el viejo) / ejecutor: servidor / forzar: function dke:isl/rv_now {m:2}
$function dke:isl/rv_start {m:$(m)}
scoreboard players set #n dke.isl 600
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.rvc,limit=1] run function dke:isl/rv_loop
scoreboard players set $rv dke.isl 0
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.rvc]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.rvh]
