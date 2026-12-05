# Ultimate v202: calcula el destino junto a la torre dke.osl.nx: punto dke.osl.e2 a 10 bloques del eje (suelo + 1) y eje dke.osl.ax2 a esa altura / ejecutor: marcador dke.crystal de la torre / forzar: /function dke:force/obsidian_slash
kill @e[type=minecraft:marker,tag=dke.osl.e2]
kill @e[type=minecraft:marker,tag=dke.osl.ax2]
execute facing entity @e[type=minecraft:marker,tag=dke.osl.c,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~1 ~ {Tags:["dke.osl.e2"]}
execute store result score $y dke.osl run data get entity @e[type=minecraft:marker,tag=dke.osl.e2,limit=1] Pos[1] 100
summon minecraft:marker ~ ~ ~ {Tags:["dke.osl.ax2"]}
execute store result entity @e[type=minecraft:marker,tag=dke.osl.ax2,limit=1] Pos[1] double 0.01 run scoreboard players get $y dke.osl
