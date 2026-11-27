# Ejecutor: cabeza de laser, en su posicion. Avanza 2.25 bloques/tick hacia la torre destino; al llegar toma la siguiente; sin mas torres = terminado
function dke:ds/setdst
execute if entity @n[type=minecraft:marker,tag=dke.ds.dst,distance=..2.0] run function dke:ds/hnext
execute if entity @s[tag=dke.ds.done] run return 0
function dke:ds/setdst
execute store result storage dke:ds hs.s double 0.001 run scoreboard players get @s dke.ds3
function dke:ds/hmove with storage dke:ds hs
function dke:ds/impact
