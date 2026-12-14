# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v143: hachas voladoras de ENDER BLADE (dke.ebx). Llamada cada tick desde ebl/tick solo si existe alguna. Ejecutor: cualquiera. Forzar: /function dke:ebl/x_tick
scoreboard players set $8 dke.ebx 8
execute as @e[type=minecraft:item_display,tag=dke.ebx] at @s run function dke:ebl/x_one
