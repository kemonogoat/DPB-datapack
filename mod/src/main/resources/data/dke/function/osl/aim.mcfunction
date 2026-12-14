# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v203: marca la torre dke.osl.nx: eje dke.osl.ax2 a la altura del disco (el disco y la linea van en horizontal hacia el) / ejecutor: marcador dke.crystal de la torre / forzar: /function dke:force/obsidian_disk
kill @e[type=minecraft:marker,tag=dke.osl.ax2]
summon minecraft:marker ~ ~ ~ {Tags:["dke.osl.ax2"]}
execute store result score $y dke.osl run data get entity @e[type=minecraft:marker,tag=dke.osl.c,limit=1] Pos[1] 100
execute store result entity @e[type=minecraft:marker,tag=dke.osl.ax2,limit=1] Pos[1] double 0.01 run scoreboard players get $y dke.osl
