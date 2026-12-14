# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# Ultimate v112: cuenta el tiempo de cada rayo; a los 100 ticks (cuando el rayo ya bajo del todo) devuelve el bloque original. Ejecutor: global (desde p2/sched si existe algun dke.dvgw). Forzar: /function dke:force/dive_combo
scoreboard players add @e[type=minecraft:marker,tag=dke.dvgw] dke.dva 1
execute as @e[type=minecraft:marker,tag=dke.dvgw,scores={dke.dva=100..}] at @s run function dke:dvx/gw_end with entity @s data
