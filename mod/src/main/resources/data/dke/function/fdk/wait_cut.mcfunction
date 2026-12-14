# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v208: el disco $(i) ya clavado corta su torre (chispas y sierra) mientras espera a los otros; la linea no sale hasta que los 3 cortan a la vez (fdk/all_arr) / ejecutor: global (fdk/p_mv) / forzar: /function dke:force/furious_disk
$execute if score $ar$(i) dke.fdk matches 1 at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] facing entity @e[type=minecraft:marker,tag=dke.fdk.ax$(i),limit=1] feet rotated ~ 0 positioned ^ ^ ^4.85 run function dke:fdk/cut_fx
