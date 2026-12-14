# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/fang
scoreboard players add $xld dke.f1 1
scoreboard players set $xfd dke.f1 0
tag @a remove dke.f1xd
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xd
kill @e[type=minecraft:marker,tag=dke.f1xed]
execute at @a[tag=dke.f1xd,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1xed","dke.f1xmd"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1xhd","dke.f1xmd"]}
execute as @e[type=minecraft:marker,tag=dke.f1xhd] at @s run tp @s ~ ~ ~ facing entity @e[type=minecraft:marker,tag=dke.f1xed,limit=1] feet
execute as @e[type=minecraft:marker,tag=dke.f1xhd] at @s run tp @s ~ ~ ~ ~ 0
execute as @e[type=minecraft:marker,tag=dke.f1xhd] run scoreboard players set @s dke.f1b 0
playsound minecraft:entity.evoker.prepare_attack hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1
