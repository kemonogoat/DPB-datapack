# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Ultimate v89: la calavera nace girada hacia su direccion (la usa f1/sk_hit para ver si va a chocar). Ejecutor: cristal/dragon. Forzar: /function dke:force/wither_burst_dragon o /function dke:force/cp/t2
execute facing entity @a[tag=dke.f1t,limit=1] eyes positioned ^ ^ ^4 run summon minecraft:wither_skull ~ ~ ~ {Tags:["dke.f1n","dke.fxt"]}
execute facing entity @a[tag=dke.f1t,limit=1] eyes run function dke:f1/vec
execute facing entity @a[tag=dke.f1t,limit=1] eyes as @e[type=minecraft:wither_skull,tag=dke.f1n,limit=1] positioned as @s run tp @s ~ ~ ~ ~ ~
data modify entity @e[type=minecraft:wither_skull,tag=dke.f1n,limit=1] Motion set from entity @e[type=minecraft:marker,tag=dke.f1m,limit=1] Pos
data modify entity @e[type=minecraft:wither_skull,tag=dke.f1n,limit=1] power set from entity @e[type=minecraft:marker,tag=dke.f1p,limit=1] Pos
tag @e[type=minecraft:wither_skull,tag=dke.f1n] add dke.f1sk
tag @e[type=minecraft:wither_skull,tag=dke.f1n] remove dke.f1n
function dke:f1/vec_kill
