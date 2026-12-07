# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/arrows
tag @a remove dke.f1xd
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xd
kill @e[type=minecraft:marker,tag=dke.f1xad]
execute at @a[tag=dke.f1xd,limit=1] run function dke:f1/x6d_pt
execute at @a[tag=dke.f1xd,limit=1] run function dke:f1/x6d_pt
execute at @a[tag=dke.f1xd,limit=1] run function dke:f1/x6d_pt
execute at @a[tag=dke.f1xd,limit=1] run function dke:f1/x6d_pt
execute at @a[tag=dke.f1xd,limit=1] run function dke:f1/x6d_pt
execute at @a[tag=dke.f1xd,limit=1] run function dke:f1/x6d_pt
playsound minecraft:block.note_block.bell hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.6
# DPB 1.0: zona roja en el suelo que se llena hasta que caen las flechas (2 s)
execute as @e[type=minecraft:marker,tag=dke.f1xad] at @s positioned over motion_blocking_no_leaves run dpbvfx zone ~ ~ ~ 1.4 ff2a2a 40
