# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v202: quita el disco y sus marcadores / ejecutor: cualquiera / forzar: /function dke:force/obsidian_disk
kill @e[type=minecraft:block_display,tag=dke.osl.d]
kill @e[type=minecraft:marker,tag=dke.osl.c]
kill @e[type=minecraft:marker,tag=dke.osl.g]
kill @e[type=minecraft:marker,tag=dke.osl.ax]
kill @e[type=minecraft:marker,tag=dke.osl.ax2]
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.cur
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.nx
# Ultimate v205: quita la punta A y el destino de bajada / forzar: /function dke:force/obsidian_disk
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.a
kill @e[type=minecraft:marker,tag=dke.osl.ds]
tag @a remove dke.osl.hit
scoreboard players set $ph dke.osl 0
scoreboard players set $osa dke.osl 0
scoreboard players set $ln dke.osl 0
