# Ultimate v136: formacion del taladro: la esfera absorbe energia, sonidos de bloques encajando que suben de tono; a los 24 ticks destello y empieza a caer. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run function dke:sd/orb
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run particle minecraft:portal ~ ~ ~ 4 4 4 1 20 force @a[distance=..128]
execute as @e[type=minecraft:block_display,tag=dke.sd.b] at @s if predicate dke:chance40 if predicate dke:chance40 run particle minecraft:dust{color:[0.62,0.12,1.0],scale:1.2} ~ ~ ~ 0.1 0.1 0.1 0 1 force @a[distance=..128]
execute if score $t dke.sd matches 2 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 0.58
execute if score $t dke.sd matches 5 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 0.70
execute if score $t dke.sd matches 8 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 0.82
execute if score $t dke.sd matches 11 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 0.94
execute if score $t dke.sd matches 14 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 1.06
execute if score $t dke.sd matches 17 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 1.18
execute if score $t dke.sd matches 20 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 1.30
execute if score $t dke.sd matches 23 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.stone.place hostile @a[distance=..96] ~ ~ ~ 2 1.42
execute if score $t dke.sd matches 24.. at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.sd matches 24.. at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:end_rod ~ ~ ~ 0 0 0 0.4 40 force @a[distance=..128]
execute if score $t dke.sd matches 24.. at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..128] ~ ~ ~ 3 0.6
execute if score $t dke.sd matches 24.. run kill @e[type=minecraft:marker,tag=dke.sd.s,limit=1]
execute if score $t dke.sd matches 24.. run function dke:sd/to_fall
