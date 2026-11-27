# Ultimate v132: tick de SOUL DRILL. $ph: 1 vuela desde la boca hasta 24 sobre el jugador | 2 cae recto | 3 taladra 400 ticks (20 s). Ejecutor: global (p2/tick). Forzar: /function dke:force/soul_drill
scoreboard players add $t dke.sd 1
execute unless entity @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run return run function dke:sd/stop
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4}] run return run function dke:sd/stop
execute if score $ph dke.sd matches 1 if score $t dke.sd matches 2 as @e[type=minecraft:block_display,tag=dke.sd.b] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{scale:[0.75f,0.75f,0.75f]}}
execute if score $ph dke.sd matches 1 run function dke:sd/fly
execute if score $ph dke.sd matches 2 run function dke:sd/fall
execute if score $ph dke.sd matches 3 run function dke:sd/drill
# giro de las filas (siguen al centro): lento en vuelo, rapido al taladrar
execute if score $ph dke.sd matches 1..2 as @e[type=minecraft:block_display,tag=dke.sd.cw] at @s positioned as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run tp @s ~ ~ ~ ~6 ~
execute if score $ph dke.sd matches 1..2 as @e[type=minecraft:block_display,tag=dke.sd.ccw] at @s positioned as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run tp @s ~ ~ ~ ~-6 ~
execute if score $ph dke.sd matches 3 as @e[type=minecraft:block_display,tag=dke.sd.cw] at @s positioned as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run tp @s ~ ~ ~ ~18 ~
execute if score $ph dke.sd matches 3 as @e[type=minecraft:block_display,tag=dke.sd.ccw] at @s positioned as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run tp @s ~ ~ ~ ~-18 ~
execute as @e[type=minecraft:block_display,tag=dke.sd.p] at @s run function dke:sd/p_tick
