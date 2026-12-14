# DPB mod 1.0.69: parte de BEACON SHOT (torres)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/beacon
kill @e[type=minecraft:marker,tag=dke.f1ref]
tag @a remove dke.f1bt
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1bt
execute in minecraft:the_end positioned 0.0 0.0 0.0 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1ref"]}
data modify entity @e[type=minecraft:marker,tag=dke.f1ref,limit=1] Pos[0] set from entity @s Pos[0]
data modify entity @e[type=minecraft:marker,tag=dke.f1ref,limit=1] Pos[2] set from entity @s Pos[2]
execute as @e[type=minecraft:marker,tag=dke.f1ref] at @s run tp @s ~ ~ ~ facing entity @a[tag=dke.f1bt,limit=1] feet
data modify entity @e[type=minecraft:marker,tag=dke.f1ref,limit=1] Rotation[1] set value 0f
execute as @e[type=minecraft:marker,tag=dke.f1ref] at @s run function dke:f1/bm_p
playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.7
kill @e[type=minecraft:marker,tag=dke.f1ref]
tag @a remove dke.f1bt
