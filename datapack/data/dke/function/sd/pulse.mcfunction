# Ultimate v135: pulso de potencia: estallido fuerte del propulsor, sonido grave (dke:fx.sd.pulse) y el taladro gira mas rapido 10 ticks. Ejecutor: global. Forzar: /function dke:force/soul_drill
scoreboard players set $pul dke.sd 10
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound dke:fx.sd.pulse hostile @a[distance=..96] ~ ~ ~ 3 1
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:dragon_breath ^ ^ ^-1.5 3 1 3 0.25 80 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:dust{color:[0.85,0.4,1.0],scale:4.0} ^ ^ ^-1.5 3 1 3 0 40 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:reverse_portal ^ ^ ^-1.5 3 1 3 0.6 80 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run particle minecraft:explosion ~ ~0.5 ~ 1.5 0.3 1.5 0 4 force @a[distance=..96]
