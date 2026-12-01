# Ultimate v164: ISLA JARDIN: se ejecuta una vez al encender el datapack ($init dke.isl = 2; v164: sube de 1 a 2 para repetirlo en mundos donde v163 fallo); si no hay pelea (dragon con dke.started), crea la isla jardin completa / ejecutor: servidor (gate/tick) / forzar: scoreboard players reset $init dke.isl
scoreboard players set $init dke.isl 2
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] run function dke:isl/garden
