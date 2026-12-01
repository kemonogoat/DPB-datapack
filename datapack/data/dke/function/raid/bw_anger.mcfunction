# Ultimate v172: el warden de la raid se enfada al maximo con el jugador mas cercano (asi no se va bajo tierra ni se queda quieto) / ejecutor: warden dke.rbw libre / forzar: execute as @e[tag=dke.rbw] at @s run function dke:raid/bw_anger
execute unless entity @p[gamemode=!spectator,gamemode=!creative,distance=..160] run return 0
data modify storage dke:raid an set value {suspects:[{anger:150}]}
data modify storage dke:raid an.suspects[0].uuid set from entity @p[gamemode=!spectator,gamemode=!creative,distance=..160] UUID
data modify entity @s anger set from storage dke:raid an
