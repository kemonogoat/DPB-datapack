# DPB mod 1.0.69: parte de FANG WAVE (torres)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/fang
kill @e[type=minecraft:marker,tag=dke.f1fh]
kill @e[type=minecraft:marker,tag=dke.f1fend]
scoreboard players set $fe dke.f1 0
tag @a remove dke.f1ts
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1ts
execute at @a[tag=dke.f1ts,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1fend"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1fh"]}
execute as @e[type=minecraft:marker,tag=dke.f1fh] at @s run tp @s ~ ~ ~ facing entity @e[type=minecraft:marker,tag=dke.f1fend,limit=1] feet
playsound minecraft:entity.evoker.prepare_attack hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1
