# Ultimate v202: avanza horizontal hacia el eje de la torre; se clava al tocar un bloque solido con el borde (3.6 bloques delante) o a 3.6 del eje / ejecutor: marcador dke.osl.c, mirando al eje / forzar: /function dke:force/obsidian_slash
execute unless block ^ ^ ^3.6 #dke:osl_soft run return run function dke:osl/arrive
execute if entity @e[type=minecraft:marker,tag=dke.osl.ax,distance=..3.6,limit=1] run return run function dke:osl/arrive
tp @s ^ ^ ^0.15
