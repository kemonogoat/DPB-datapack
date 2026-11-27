# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/fang
scoreboard players add $xlt dke.f1 1
scoreboard players set $xft dke.f1 0
tag @a remove dke.f1xt
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xt
kill @e[type=minecraft:marker,tag=dke.f1xet]
execute at @a[tag=dke.f1xt,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1xet","dke.f1xmt"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1xht","dke.f1xmt"]}
execute as @e[type=minecraft:marker,tag=dke.f1xht] at @s run tp @s ~ ~ ~ facing entity @e[type=minecraft:marker,tag=dke.f1xet,limit=1] feet
execute as @e[type=minecraft:marker,tag=dke.f1xht] at @s run tp @s ~ ~ ~ ~ 0
execute as @e[type=minecraft:marker,tag=dke.f1xht] run scoreboard players set @s dke.f1b 0
playsound minecraft:entity.evoker.prepare_attack hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
