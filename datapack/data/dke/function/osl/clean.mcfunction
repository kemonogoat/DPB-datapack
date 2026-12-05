# Ultimate v202: quita el disco y sus marcadores / ejecutor: cualquiera / forzar: /function dke:force/obsidian_slash
kill @e[type=minecraft:block_display,tag=dke.osl.d]
kill @e[type=minecraft:marker,tag=dke.osl.c]
kill @e[type=minecraft:marker,tag=dke.osl.e]
kill @e[type=minecraft:marker,tag=dke.osl.e2]
kill @e[type=minecraft:marker,tag=dke.osl.ax]
kill @e[type=minecraft:marker,tag=dke.osl.ax2]
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.cur
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.nx
tag @a remove dke.osl.hit
scoreboard players set $ph dke.osl 0
scoreboard players set $osa dke.osl 0
scoreboard players set $ln dke.osl 0
