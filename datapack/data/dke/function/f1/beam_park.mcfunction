# Ultimate v88: "apaga" el rayo de un cristal (ejecutor: cristal). beam_target no se puede borrar (MC-122840): se apunta al bloque del propio cristal
data modify storage dke:f1 bt set value [I;0,0,0]
execute store result storage dke:f1 bt[0] int 1 run data get entity @s Pos[0]
execute store result storage dke:f1 bt[1] int 1 run data get entity @s Pos[1]
execute store result storage dke:f1 bt[2] int 1 run data get entity @s Pos[2]
data modify entity @s beam_target set from storage dke:f1 bt
