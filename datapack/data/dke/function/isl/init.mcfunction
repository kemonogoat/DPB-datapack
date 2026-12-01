# Ultimate v163: ISLA JARDIN: se ejecuta una sola vez al encender el datapack ($init dke.isl); si no hay dragon, crea la isla jardin completa / ejecutor: servidor (gate/tick) / forzar: scoreboard players reset $init dke.isl
scoreboard players set $init dke.isl 1
execute unless entity @e[type=minecraft:ender_dragon,limit=1] run function dke:isl/garden
