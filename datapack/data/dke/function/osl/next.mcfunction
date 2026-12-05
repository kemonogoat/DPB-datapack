# Ultimate v202: marca la siguiente torre: la mas lejana a la actual (zigzag) y activa la linea ($ln 1) / ejecutor: global / forzar: /function dke:force/obsidian_slash
execute as @e[type=minecraft:marker,tag=dke.osl.cur,limit=1] at @s as @e[type=minecraft:marker,tag=dke.crystal,tag=!dke.osl.cur,sort=furthest,limit=1] run tag @s add dke.osl.nx
execute unless entity @e[type=minecraft:marker,tag=dke.osl.nx,limit=1] run return 0
execute as @e[type=minecraft:marker,tag=dke.osl.nx,limit=1] at @s run function dke:osl/aim
scoreboard players set $ln dke.osl 1
