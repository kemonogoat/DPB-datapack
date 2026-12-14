# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v203: el disco sale hacia la torre marcada (dke.osl.ax2 pasa a dke.osl.ax): 3 bloques/s al principio, 6 bloques/s entre torres ($n >= 1) / ejecutor: global / forzar: /function dke:force/obsidian_disk
kill @e[type=minecraft:marker,tag=dke.osl.ax]
tag @e[type=minecraft:marker,tag=dke.osl.ax2] add dke.osl.ax
tag @e[type=minecraft:marker,tag=dke.osl.ax] remove dke.osl.ax2
tag @a remove dke.osl.hit
scoreboard players set $ph dke.osl 2
scoreboard players set $ln dke.osl 0
scoreboard players set $t dke.osl 0
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:item.trident.riptide_3 hostile @a[distance=..96] ~ ~ ~ 3 0.6
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:entity.wither.shoot hostile @a[distance=..96] ~ ~ ~ 2 0.5
