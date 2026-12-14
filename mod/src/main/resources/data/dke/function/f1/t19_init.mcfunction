# DPB mod 1.0.69: parte de WIND MINES (torres)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/mine
tag @a remove dke.f1ts
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1ts
kill @e[type=minecraft:marker,tag=dke.f1rm]
execute as @a[tag=dke.f1ts] at @s run function dke:f1/rm_spawn
execute as @e[type=minecraft:marker,tag=dke.f1rm] at @s positioned over motion_blocking run function dke:f1/wmine_spawn
kill @e[type=minecraft:marker,tag=dke.f1rm]
tag @a remove dke.f1ts
playsound minecraft:entity.evoker.prepare_summon hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.2
