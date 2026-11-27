# Ultimate v97: carga (1 s): energia que se concentra en el cristal. Ejecutor: cristal de la torre. Forzar: /function dke:force/cp/t31
execute at @e[type=minecraft:end_crystal,tag=dke.f1lc,limit=1] run particle minecraft:reverse_portal ~ ~ ~ 1.5 1.5 1.5 0.05 15 force @a[distance=..128]
execute at @e[type=minecraft:end_crystal,tag=dke.f1lc,limit=1] run particle minecraft:dust{color:[1.0,0.075,0.973],scale:1.2} ~ ~ ~ 1 1 1 0 6 force @a[distance=..128]
execute if score $tt dke.f1 matches 2 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.6
execute if score $tt dke.f1 matches 12 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.1
