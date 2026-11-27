# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/fang
tag @a remove dke.f1xt
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xt
kill @e[type=minecraft:marker,tag=dke.f1xct]
execute at @a[tag=dke.f1xt,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1xct","dke.f1xmt"]}
playsound minecraft:entity.evoker.prepare_attack hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
