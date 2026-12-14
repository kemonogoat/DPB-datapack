# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Ejecutor: global. 6 tridentes sobre el dragon: fila de arriba (ids 1,2,3 = izq/centro/der, 9 bloques sobre el dragon) y fila de abajo (ids 4,5,6, 2 bloques mas abajo). Las 3 columnas salen del mismo punto y se abren en abanico (+-30 grados, ver omt/aim)
scoreboard players set $nt dke.omt 6
scoreboard players set $w dke.omt 0
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~9 ~ run function dke:omt/cs_one1
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~9 ~ run function dke:omt/cs_one2
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~9 ~ run function dke:omt/cs_one3
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~7 ~ run function dke:omt/cs_one4
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~7 ~ run function dke:omt/cs_one5
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~7 ~ run function dke:omt/cs_one6
# DPB mod 1.0.33: estela de luz de los 6 tridentes (dpbvfx trail, oro) en vez de particulas en omt/fly. Ejecutor: global. Forzar: /dpb attack corona_shotgun
dpbvfx trail @e[type=minecraft:item_display,tag=dke.omt.cs,tag=!dke.omt.st] FFC23D 0.35 12 0.6
