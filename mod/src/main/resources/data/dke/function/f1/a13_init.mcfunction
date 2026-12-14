# DPB mod 1.0.69: parte de HYPERCHARGE (CP) (Chaos Prison)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/ghast
scoreboard players set $big dke.f1 1
scoreboard players set $h dke.f1 1
scoreboard players set $hn dke.f1 0
scoreboard players set $hs dke.f1 0
scoreboard players set $hk dke.f1 0
scoreboard players set $hl dke.f1 0
kill @e[type=minecraft:ghast,tag=dke.f1gh]
summon minecraft:ghast ~ ~6 ~ {NoAI:1b,PersistenceRequired:1b,Tags:["dke.f1gh"],attributes:[{id:"minecraft:generic.max_health",base:100d}],Health:100f}
playsound minecraft:entity.ghast.warn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4.2 0.6
particle minecraft:poof ~ ~6 ~ 1 1 1 0.05 30 force @a[distance=..96]
# v41: aviso en la barra de accion (blanco, mayusculas), como el aviso de cristales restantes
title @a[predicate=dke:dragon_lair] actionbar {"text":"HYPERCHARGE INCOMING - DESTROY THE GHAST","color":"white"}
# v41: si no hay ninguna torre activa, se regenera una (y esa torre ataca con el abanico de sonic booms hasta el fin de la hiper carga)
tag @e[type=minecraft:end_crystal] remove dke.f1hc
execute unless entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run function dke:f1/a13_regen
