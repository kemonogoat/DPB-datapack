# DPB mod 1.0: ISLA JARDIN: la primera vez que se entra al End (al encenderse el datapack, $init dke.isl distinto de 4) reinicia la isla completa (pilares, portal, jardin). Nada si ya hay pelea (dragon con dke.started) / ejecutor: servidor (gate/tick) / forzar: scoreboard players reset $init dke.isl
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] run return run scoreboard players set $init dke.isl 4
function dke:isl/reset
