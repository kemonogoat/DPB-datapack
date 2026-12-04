# Ultimate v189: inicio de la orbita: guarda en cada item su angulo respecto al centro dke.cpc (dke.sxa, grados) y su altura relativa (dke.sxh, centesimas); velocidad a 1 tick / ejecutor: servidor (cpi_mid) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run data modify entity @s teleport_duration set value 1
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run function dke:p1s/sp_one
scoreboard players set $sang dke.p1s 0
