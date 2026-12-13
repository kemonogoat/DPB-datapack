# Ultimate v88: rayo del cristal (ejecutor) al marcador con tag dke.f1bto
data modify storage dke:f1 bt set value [I;0,0,0]
execute store result storage dke:f1 bt[0] int 1 run data get entity @e[type=minecraft:marker,tag=dke.f1bto,limit=1] Pos[0]
execute store result storage dke:f1 bt[1] int 1 run data get entity @e[type=minecraft:marker,tag=dke.f1bto,limit=1] Pos[1]
execute store result storage dke:f1 bt[2] int 1 run data get entity @e[type=minecraft:marker,tag=dke.f1bto,limit=1] Pos[2]
data modify entity @s beam_target set from storage dke:f1 bt
