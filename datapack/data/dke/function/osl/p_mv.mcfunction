# Ultimate v202: viaje a 0.15 bloques/tick (3 bloques/s): primero al punto dke.osl.e (recto, tambien en altura) y luego horizontal hacia el eje de la torre hasta tocarla ($ap 1); dano 40 a quien este en su camino (osl/hit) / ejecutor: global / forzar: /function dke:force/obsidian_slash
execute if score $ap dke.osl matches 0 as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s facing entity @e[type=minecraft:marker,tag=dke.osl.e,limit=1] feet run tp @s ^ ^ ^0.15
execute if score $ap dke.osl matches 0 as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s if entity @e[type=minecraft:marker,tag=dke.osl.e,distance=..0.16,limit=1] run function dke:osl/at_e
execute if score $ap dke.osl matches 1 as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s facing entity @e[type=minecraft:marker,tag=dke.osl.ax,limit=1] feet run function dke:osl/approach
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] positioned ~-3.5 ~-1.5 ~-3.5 as @a[gamemode=!spectator,dx=7,dy=2.5,dz=7,tag=!dke.osl.hit] at @s if entity @e[type=minecraft:marker,tag=dke.osl.c,distance=..4.6] run function dke:osl/hit
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~-0.5 ~ 2 0 2 0.2 6 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:sweep_attack ~ ~ ~ 2 0 2 0 1 force @a[distance=..96]
scoreboard players operation $m dke.osl = $t dke.osl
scoreboard players operation $m dke.osl %= $6 dke.osl
execute if score $m dke.osl matches 0 at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:block.grindstone.use hostile @a[distance=..48] ~ ~ ~ 1.5 0.6
