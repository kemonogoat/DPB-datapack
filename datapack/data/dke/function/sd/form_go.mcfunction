# Ultimate v136: la esfera llega: se queda en el centro, aparecen los bloques (ya a tamano 1,5) y empiezan a llegar desde fuera. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] as @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run tp @s ~ ~ ~
scoreboard players set $ph dke.sd 4
scoreboard players set $t dke.sd 0
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/build
execute as @e[type=minecraft:block_display,tag=dke.sd.b] run data merge entity @s {transformation:{scale:[1.5f,1.5f,1.5f]}}
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.beacon.activate hostile @a[distance=..128] ~ ~ ~ 3 0.6
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..128] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
