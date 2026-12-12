# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute facing entity @a[tag=dke.f1t,limit=1] eyes positioned ^ ^ ^7 run summon minecraft:wind_charge ~ ~ ~ {Tags:["dke.f1n","dke.fxt"]}
execute facing entity @a[tag=dke.f1t,limit=1] eyes run function dke:f1/vec
data modify entity @e[type=minecraft:wind_charge,tag=dke.f1n,limit=1] Motion set from entity @e[type=minecraft:marker,tag=dke.f1w,limit=1] Pos
data modify entity @e[type=minecraft:wind_charge,tag=dke.f1n,limit=1] Owner set from entity @s UUID
tag @e[type=minecraft:wind_charge,tag=dke.f1n] remove dke.f1n
function dke:f1/vec_kill
