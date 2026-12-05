# Ultimate v203: un paso de 0.15 en horizontal hacia el eje de la torre (dke.osl.ax, puesto a la altura del disco); se clava (osl/arrive) si a <=12 del eje el borde (3.6 delante) toca un bloque solido o a <=3.6 del eje; luego sigue el suelo (osl/gnd) / ejecutor: marcador dke.osl.c / forzar: /function dke:force/obsidian_slash
execute unless score $ph dke.osl matches 2 run return 0
execute store result score $y dke.osl run data get entity @s Pos[1] 100
execute store result entity @e[type=minecraft:marker,tag=dke.osl.ax,limit=1] Pos[1] double 0.01 run scoreboard players get $y dke.osl
execute if entity @e[type=minecraft:marker,tag=dke.osl.ax,distance=..3.6,limit=1] run return run function dke:osl/arrive
execute if entity @e[type=minecraft:marker,tag=dke.osl.ax,distance=..12,limit=1] facing entity @e[type=minecraft:marker,tag=dke.osl.ax,limit=1] feet rotated ~ 0 unless block ^ ^ ^3.6 #dke:osl_soft run return run function dke:osl/arrive
execute facing entity @e[type=minecraft:marker,tag=dke.osl.ax,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^0.15
execute at @s run function dke:osl/gnd
