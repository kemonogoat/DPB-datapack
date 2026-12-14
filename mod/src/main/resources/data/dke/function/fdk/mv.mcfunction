# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: un paso de 0.18 del disco $(i) hacia su eje dke.fdk.ax$(i) (a su altura); se clava (fdk/arrive) si esta a 4.95 del eje o si a <=14 el borde toca un bloque solido; sigue el suelo con osl/gnd / ejecutor: marcador dke.fdk.c$(i) / forzar: /function dke:force/furious_disk
$execute if score $ar$(i) dke.fdk matches 1 run return 0
$execute unless entity @e[type=minecraft:marker,tag=dke.fdk.ax$(i),limit=1] run return run function dke:fdk/arrive {i:$(i)}
execute store result score $y dke.fdk run dpbhook dget y 100
$execute store result entity @e[type=minecraft:marker,tag=dke.fdk.ax$(i),limit=1] Pos[1] double 0.01 run scoreboard players get $y dke.fdk
$execute if entity @e[type=minecraft:marker,tag=dke.fdk.ax$(i),distance=..4.95,limit=1] run return run function dke:fdk/arrive {i:$(i)}
$execute if entity @e[type=minecraft:marker,tag=dke.fdk.ax$(i),distance=..14,limit=1] facing entity @e[type=minecraft:marker,tag=dke.fdk.ax$(i),limit=1] feet rotated ~ 0 unless block ^ ^ ^4.95 #dke:osl_soft run return run function dke:fdk/arrive {i:$(i)}
$execute facing entity @e[type=minecraft:marker,tag=dke.fdk.ax$(i),limit=1] feet rotated ~ 0 run tp @s ^ ^ ^0.18
execute at @s run function dke:osl/gnd
