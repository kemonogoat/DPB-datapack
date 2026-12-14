# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v207: OBSIDIAN DISK +20 % de velocidad (paso 0.18: 10.8 / 21.6 b/s) y +10 % de tamano (9.625 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v206: OBSIDIAN DISK 25 % mas grande (8.75 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v203: un paso de 0.15 en horizontal hacia el eje de la torre (dke.osl.ax, puesto a la altura del disco); se clava (osl/arrive) si a <=12 del eje el borde (3.6 delante) toca un bloque solido o a <=3.6 del eje; luego sigue el suelo (osl/gnd) / ejecutor: marcador dke.osl.c / forzar: /function dke:force/obsidian_disk
execute unless score $ph dke.osl matches 2 run return 0
execute store result score $y dke.osl run dpbhook dget y 100
execute store result entity @e[type=minecraft:marker,tag=dke.osl.ax,limit=1] Pos[1] double 0.01 run scoreboard players get $y dke.osl
execute if entity @e[type=minecraft:marker,tag=dke.osl.ax,distance=..4.95,limit=1] run return run function dke:osl/arrive
execute if entity @e[type=minecraft:marker,tag=dke.osl.ax,distance=..14,limit=1] facing entity @e[type=minecraft:marker,tag=dke.osl.ax,limit=1] feet rotated ~ 0 unless block ^ ^ ^4.95 #dke:osl_soft run return run function dke:osl/arrive
execute facing entity @e[type=minecraft:marker,tag=dke.osl.ax,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^0.18
execute at @s run function dke:osl/gnd
