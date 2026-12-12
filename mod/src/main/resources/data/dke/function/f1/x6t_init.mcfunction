# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/arrows
tag @a remove dke.f1xt
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xt
kill @e[type=minecraft:marker,tag=dke.f1xat]
execute at @a[tag=dke.f1xt,limit=1] run function dke:f1/x6t_pt
execute at @a[tag=dke.f1xt,limit=1] run function dke:f1/x6t_pt
execute at @a[tag=dke.f1xt,limit=1] run function dke:f1/x6t_pt
execute at @a[tag=dke.f1xt,limit=1] run function dke:f1/x6t_pt
execute at @a[tag=dke.f1xt,limit=1] run function dke:f1/x6t_pt
execute at @a[tag=dke.f1xt,limit=1] run function dke:f1/x6t_pt
playsound minecraft:block.note_block.bell hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 0.6
# DPB 1.0: zona roja en el suelo que se llena hasta que caen las flechas (2 s; caen hasta 2,5 bloques del centro)
execute as @e[type=minecraft:marker,tag=dke.f1xat] at @s positioned over motion_blocking_no_leaves run dpbvfx zone ~ ~ ~ 2.7 ff2a2a 40
