# Ultimate v202: el disco sale hacia la torre marcada (dke.osl.e2/ax2 pasan a dke.osl.e/ax) a 3 bloques/s / ejecutor: global / forzar: /function dke:force/obsidian_slash
kill @e[type=minecraft:marker,tag=dke.osl.e]
kill @e[type=minecraft:marker,tag=dke.osl.ax]
tag @e[type=minecraft:marker,tag=dke.osl.e2] add dke.osl.e
tag @e[type=minecraft:marker,tag=dke.osl.e] remove dke.osl.e2
tag @e[type=minecraft:marker,tag=dke.osl.ax2] add dke.osl.ax
tag @e[type=minecraft:marker,tag=dke.osl.ax] remove dke.osl.ax2
tag @a remove dke.osl.hit
scoreboard players set $ph dke.osl 2
scoreboard players set $ap dke.osl 0
scoreboard players set $ln dke.osl 0
scoreboard players set $t dke.osl 0
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:item.trident.riptide_3 hostile @a[distance=..96] ~ ~ ~ 3 0.6
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:entity.wither.shoot hostile @a[distance=..96] ~ ~ ~ 2 0.5
