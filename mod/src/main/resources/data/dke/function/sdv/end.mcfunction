# DPB mod 1.0.69: parte de SUPER DIVE (Prime)
kill @e[type=minecraft:marker,tag=dke.sdv.o]
scoreboard players set $sd dke.sq 0
# Ultimate v108: fin del super dive = fin de los efectos de DIVE COMBO. Ejecutor: global.
scoreboard players set $dvc dke.sq 0
# Ultimate v118: limpia las marcas de color de los senuelos.
tag @e[type=minecraft:ender_dragon] remove dke.dvd1
tag @e[type=minecraft:ender_dragon] remove dke.dvd2
