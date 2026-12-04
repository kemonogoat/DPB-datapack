# Ultimate v168: ISLA JARDIN: la primera vez que se entra al End (al encenderse el datapack, $init dke.isl distinto de 4) crea la isla modificada completa con isl/reset (pilares/torre del mod + isla jardin). En mundos de v167 o antes se hace una vez mas. Nada si hay pelea (dragon con dke.started) / ejecutor: servidor (gate/tick) / forzar: scoreboard players reset $init dke.isl
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] run return run scoreboard players set $init dke.isl 4
function dke:isl/reset
