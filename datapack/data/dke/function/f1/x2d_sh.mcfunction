# DPB mod 1.0.16: el proyectil se ve como un atomo (tag dke.atom: el mod dibuja nucleo y orbitas y oculta la bola de fuego) / ejecutor: dragon / forzar: /function dke:force/cp/a2
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute positioned ^ ^ ^7 run summon minecraft:small_fireball ~ ~ ~ {Tags:["dke.f1n","dke.atom"]}
function dke:f1/vec
data modify entity @e[type=minecraft:small_fireball,tag=dke.f1n,limit=1] Motion set from entity @e[type=minecraft:marker,tag=dke.f1m,limit=1] Pos
data modify entity @e[type=minecraft:small_fireball,tag=dke.f1n,limit=1] power set from entity @e[type=minecraft:marker,tag=dke.f1p,limit=1] Pos
tag @e[type=minecraft:small_fireball,tag=dke.f1n] remove dke.f1n
function dke:f1/vec_kill
