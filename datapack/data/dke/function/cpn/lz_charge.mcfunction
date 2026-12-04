# Ultimate v198: a23: carga (energia que se junta bajo el dragon) / ejecutor: dragon / forzar: /function dke:force/cp/a23
execute at @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] run particle minecraft:reverse_portal ~ ~ ~ 2 2 2 0.05 20 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] run particle minecraft:dust{color:[1.0,0.075,0.973],scale:1.5} ~ ~ ~ 1.2 1.2 1.2 0 8 force @a[distance=..128]
execute if score $t dke.f1 matches 2 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.6
execute if score $t dke.f1 matches 12 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.1
