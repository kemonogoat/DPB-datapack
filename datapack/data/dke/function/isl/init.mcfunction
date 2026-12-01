# Ultimate v166: ISLA JARDIN: se ejecuta una vez al encender el datapack ($init dke.isl = 3). Sin isla: isla jardin completa. Con la isla de v164 ($init 2): vuelve a pasar el pasto (quita las plantas altas, 2 estanques) y anade gallinas y ranas (up166). Nada si hay pelea (dragon con dke.started) / ejecutor: servidor (gate/tick) / forzar: scoreboard players reset $init dke.isl
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] run return run scoreboard players set $init dke.isl 3
execute if score $init dke.isl matches 2 run scoreboard players set $up dke.isl 1
execute if score $init dke.isl matches 2 run function dke:isl/green
execute unless score $init dke.isl matches 2 run function dke:isl/garden
scoreboard players set $init dke.isl 3
