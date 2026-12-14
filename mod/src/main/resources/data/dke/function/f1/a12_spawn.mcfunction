# DPB mod 1.0.69: parte de CREEPER MARK (Chaos Prison)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute at @e[type=minecraft:marker,tag=dke.f1smk] run function dke:fx/cp/smoke
execute as @e[type=minecraft:marker,tag=dke.f1smk] at @s run summon minecraft:creeper ~ ~ ~ {Fuse:30,ignited:1b,NoAI:1b,PersistenceRequired:1b,Tags:["dke.f1cre"]}
kill @e[type=minecraft:marker,tag=dke.f1smk]
tag @a remove dke.f1ds
