# Una flecha en la direccion actual (rotacion del contexto), a 3 bloques de la torre
execute positioned ^ ^ ^3 run summon minecraft:arrow ~ ~ ~ {Tags:["dke.f1n"],pickup:0b}
function dke:f1/vec
data modify entity @e[type=minecraft:arrow,tag=dke.f1n,limit=1] Motion set from entity @e[type=minecraft:marker,tag=dke.f1w,limit=1] Pos
tag @e[type=minecraft:arrow,tag=dke.f1n] remove dke.f1n
function dke:f1/vec_kill
