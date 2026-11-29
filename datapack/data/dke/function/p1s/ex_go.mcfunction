# Ultimate v160: el fragmento/la estrella sale despacio (teleport_duration del summon) 6 bloques hacia el centro y sube 2: inicio de la espiral, a 30 bloques del ojo / ejecutor: item dke.p1nw / forzar: automatico (s3 ticks 41 y 51)
execute store result score #a dke.p1s run data get entity @s Pos[1] 100
scoreboard players add #a dke.p1s 200
execute store result storage dke:p1s ex.y double 0.01 run scoreboard players get #a dke.p1s
function dke:p1s/ex_tp with storage dke:p1s ex
tag @s remove dke.p1nw
playsound minecraft:entity.allay.item_thrown hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.5 0.3
