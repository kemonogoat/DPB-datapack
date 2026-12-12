# DPB mod 1.0.25: solo mueve los nucleos del agujero negro (tornado:core/tick); quitados los asientos y jugadores del tornado viejo (sin uso desde 1.0.6) / ejecutor: servidor (dke:pz/g_tornado) / forzar: /function dke:force/blackhole
execute as @e[type=minecraft:marker,tag=tornado_core] at @s run function tornado:core/tick
