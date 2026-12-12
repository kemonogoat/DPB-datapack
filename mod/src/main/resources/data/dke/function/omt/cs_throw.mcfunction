# Ejecutor: global. 6 tridentes sobre el dragon: fila de arriba (ids 1,2,3 = izq/centro/der, 9 bloques sobre el dragon) y fila de abajo (ids 4,5,6, 2 bloques mas abajo). Las 3 columnas salen del mismo punto y se abren en abanico (+-30 grados, ver omt/aim)
scoreboard players set $nt dke.omt 6
scoreboard players set $w dke.omt 0
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~9 ~ run function dke:omt/cs_one1
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~9 ~ run function dke:omt/cs_one2
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~9 ~ run function dke:omt/cs_one3
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~7 ~ run function dke:omt/cs_one4
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~7 ~ run function dke:omt/cs_one5
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~7 ~ run function dke:omt/cs_one6
