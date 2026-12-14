# DPB mod 1.0.69: parte de WITHER SKELETONS (torres)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/summon_w
tag @a remove dke.f1ts
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1ts
kill @e[type=minecraft:marker,tag=dke.f1prm]
execute as @a[tag=dke.f1ts,limit=1] at @s run function dke:f1/spots
execute as @e[type=minecraft:marker,tag=dke.f1prm] at @s run function dke:f1/wsk_spawn
kill @e[type=minecraft:marker,tag=dke.f1prm]
tag @a remove dke.f1ts
playsound minecraft:entity.wither_skeleton.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.6
