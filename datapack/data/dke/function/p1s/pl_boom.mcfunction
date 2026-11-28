# Ultimate v155: la perla explota (con la rotura del ojo, to_s4) / ejecutor: perla dke.rpe / forzar: execute as @e[tag=dke.rpe] at @s run function dke:p1s/pl_boom
particle minecraft:explosion ~ ~ ~ 0.3 0.3 0.3 0 3 force @a[distance=..160]
particle minecraft:reverse_portal ~ ~ ~ 0.3 0.3 0.3 1.2 120 force @a[distance=..160]
particle minecraft:dragon_breath ~ ~ ~ 0.4 0.4 0.4 0.08 40 force @a[distance=..160]
particle minecraft:item{item:{id:"minecraft:ender_pearl",count:1}} ~ ~ ~ 0.2 0.2 0.2 0.3 30 force @a[distance=..160]
playsound minecraft:entity.ender_eye.death hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.6 0.3
kill @s
