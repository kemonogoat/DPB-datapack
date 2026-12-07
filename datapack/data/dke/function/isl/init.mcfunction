# DPB mod 1.0: ISLA JARDIN: la primera vez que se entra al End (al encenderse el datapack, $init dke.isl distinto de 4) reinicia la isla completa (pilares, portal, jardin). Si ya hay una pelea en marcha no toca nada; el dragon vanilla de la primera entrada (esperando en el ojo del inicio, $p1w 1) no cuenta: se quita con todo lo suyo y salen las 4 perlas de la invocacion / ejecutor: servidor (gate/tick) / forzar: scoreboard players reset $init dke.isl
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] unless score $p1w dke.compat matches 1 run return run scoreboard players set $init dke.isl 4
function dke:p1s/reset
function dke:isl/reset
