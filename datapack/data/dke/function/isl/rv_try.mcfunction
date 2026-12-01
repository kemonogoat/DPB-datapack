# Ultimate v172: RIO: un intento de linea: angulo y desplazamiento al azar y recorrido de prueba (rv_dw) / ejecutor: servidor / forzar: function dke:isl/river_new
execute store result score $rva dke.isl run random value 0..179
execute store result score $rvd dke.isl run random value 16..44
execute store result score #s dke.isl run random value 0..1
execute if score #s dke.isl matches 1 run scoreboard players operation $rvd dke.isl *= #m1 dke.isl
execute store result storage dke:isl rv.a int 1 run scoreboard players get $rva dke.isl
execute store result storage dke:isl rv.d int 1 run scoreboard players get $rvd dke.isl
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.rvc]
function dke:isl/rv_sum with storage dke:isl rv
scoreboard players set #bad dke.isl 0
scoreboard players set #n dke.isl 150
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.rvc,limit=1] run function dke:isl/rv_dw
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.rvc]
scoreboard players remove #try dke.isl 1
execute if score #bad dke.isl matches 1 if score #try dke.isl matches 1.. run function dke:isl/rv_try
