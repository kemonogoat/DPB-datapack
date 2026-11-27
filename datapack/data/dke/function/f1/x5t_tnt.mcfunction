# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
$execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1xt,limit=1] feet rotated ~ -25 positioned ^ ^ ^5 run summon minecraft:tnt ~ ~ ~ {fuse:80,Tags:["dke.f1n","dke.fxt"]}
$execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1xt,limit=1] feet rotated ~ -25 positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^$(L) {Tags:["dke.f1m"]}
data modify entity @e[type=minecraft:tnt,tag=dke.f1n,limit=1] Motion set from entity @e[type=minecraft:marker,tag=dke.f1m,limit=1] Pos
tag @e[type=minecraft:tnt,tag=dke.f1n] remove dke.f1n
kill @e[type=minecraft:marker,tag=dke.f1m]
