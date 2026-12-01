# Ultimate v172: RIO: recorrido de prueba (pasos de 2 bloques): #bad 1 si pasa a menos de 11 de un estanque, a 10 de la llegada del puente (117, 0) o por pilares/troncos/decoracion / ejecutor: cursor dke.isl.rvc / forzar: function dke:isl/river_new
execute at @s run tp @s ^ ^ ^2
execute if entity @s[x=26,y=64,z=18,distance=..11] run return run scoreboard players set #bad dke.isl 1
execute if entity @s[x=-30,y=64,z=-22,distance=..11] run return run scoreboard players set #bad dke.isl 1
execute if entity @s[x=117,y=64,z=0,distance=..10] run return run scoreboard players set #bad dke.isl 1
execute at @s positioned over motion_blocking_no_leaves if block ~ ~-1 ~ #dke:isl_rvbad run return run scoreboard players set #bad dke.isl 1
execute at @s positioned ^2 ^ ^ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ #dke:isl_rvbad run return run scoreboard players set #bad dke.isl 1
execute at @s positioned ^-2 ^ ^ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ #dke:isl_rvbad run return run scoreboard players set #bad dke.isl 1
scoreboard players remove #n dke.isl 1
execute if score #n dke.isl matches 1.. run function dke:isl/rv_dw
