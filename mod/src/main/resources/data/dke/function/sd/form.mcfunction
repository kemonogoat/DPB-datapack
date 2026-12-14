# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v136: formacion del taladro: la esfera absorbe energia, sonidos de bloques encajando que suben de tono; a los 24 ticks destello y empieza a caer. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run function dke:sd/orb
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run dpbvfx puff portal ~ ~ ~ 4 4 4 1 20 1 00E5FF
execute as @e[type=minecraft:block_display,tag=dke.sd.b] at @s if predicate dke:chance40 if predicate dke:chance40 run dpbvfx puff glow ~ ~ ~ 0.1 0.1 0.1 0 1 1.2 [0.0,0.898,1.0]
execute if score $t dke.sd matches 2 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 0.58
execute if score $t dke.sd matches 5 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 0.70
execute if score $t dke.sd matches 8 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 0.82
execute if score $t dke.sd matches 11 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 0.94
execute if score $t dke.sd matches 14 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 1.06
execute if score $t dke.sd matches 17 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 1.18
execute if score $t dke.sd matches 20 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 1.30
execute if score $t dke.sd matches 23 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 1.42
execute if score $t dke.sd matches 24.. at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 FFA96A
execute if score $t dke.sd matches 24.. at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run dpbvfx puff spark ~ ~ ~ 0 0 0 0.4 40 1 FFA96A
execute if score $t dke.sd matches 24.. at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..128] ~ ~ ~ 3 0.6
execute if score $t dke.sd matches 24.. run kill @e[type=minecraft:marker,tag=dke.sd.s,limit=1]
execute if score $t dke.sd matches 24.. run function dke:sd/to_fall
