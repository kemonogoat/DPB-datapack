# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v135: pulso de potencia: estallido fuerte del propulsor, sonido grave (dke:fx.sd.pulse) y el taladro gira mas rapido 10 ticks. Ejecutor: global. Forzar: /function dke:force/soul_drill
scoreboard players set $pul dke.sd 10
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound dke:fx.sd.pulse hostile @a[distance=..96] ~ ~ ~ 3 1
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run dpbvfx puff portal ^ ^ ^-1.5 3 1 3 0.25 80 1.2 E060FF
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run dpbvfx puff glow ^ ^ ^-1.5 3 1 3 0 40 4.0 [0.85,0.4,1.0]
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run dpbvfx puff portal ^ ^ ^-1.5 3 1 3 0.6 80 1 C060FF
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run dpbvfx puff boom ~ ~0.5 ~ 1.5 0.3 1.5 0 4 1 FFD0A0
