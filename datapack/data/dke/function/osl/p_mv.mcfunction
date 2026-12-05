# Ultimate v206: OBSIDIAN DISK 25 % mas grande (8.75 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v203: viaje: 1 paso de 0.15 (3 bloques/s) o 2 pasos entre torres (6 bloques/s, $n >= 1) con osl/mv; dano 40 a quien este en su camino (osl/hit) / ejecutor: global / forzar: /function dke:force/obsidian_disk
# Ultimate v204: el triple de rapido: 3 pasos de 0.15 (9 bloques/s) en el primer viaje y 6 pasos entre torres (18 bloques/s, $n >= 1) / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s run function dke:osl/mv
execute as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s run function dke:osl/mv
execute as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s run function dke:osl/mv
execute if score $n dke.osl matches 1.. as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s run function dke:osl/mv
execute if score $n dke.osl matches 1.. as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s run function dke:osl/mv
execute if score $n dke.osl matches 1.. as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s run function dke:osl/mv
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] positioned ~-4.4 ~-1.5 ~-4.4 as @a[gamemode=!spectator,dx=8.8,dy=2.5,dz=8.8,tag=!dke.osl.hit] at @s if entity @e[type=minecraft:marker,tag=dke.osl.c,distance=..5.8] run function dke:osl/hit
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~-0.5 ~ 2 0 2 0.2 6 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:sweep_attack ~ ~ ~ 2 0 2 0 1 force @a[distance=..96]
scoreboard players operation $m dke.osl = $t dke.osl
scoreboard players operation $m dke.osl %= $6 dke.osl
execute if score $m dke.osl matches 0 at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:block.grindstone.use hostile @a[distance=..48] ~ ~ ~ 1.5 0.6
