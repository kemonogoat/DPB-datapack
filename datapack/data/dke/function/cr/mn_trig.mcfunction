# explotan TODAS las minas existentes
tag @e[type=minecraft:item_display,tag=dke.cr.mn] add dke.cr.mx
execute as @e[type=minecraft:item_display,tag=dke.cr.mx] at @s run function dke:cr/mn_boom
