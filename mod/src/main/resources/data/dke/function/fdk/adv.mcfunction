# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: el disco $(i) avanza una punta ($v$(i) + 1, modulo 3): su linea dke.fdk.nx$(i) pasa a ser su eje dke.fdk.ax$(i) / ejecutor: global (fdk/cross) / forzar: /function dke:force/furious_disk
$scoreboard players add $v$(i) dke.fdk 1
$scoreboard players operation $v$(i) dke.fdk %= $3 dke.fdk
$kill @e[type=minecraft:marker,tag=dke.fdk.ax$(i)]
$tag @e[type=minecraft:marker,tag=dke.fdk.nx$(i)] add dke.fdk.ax$(i)
$tag @e[type=minecraft:marker,tag=dke.fdk.nx$(i)] add dke.fdk.ax
$tag @e[type=minecraft:marker,tag=dke.fdk.ax$(i)] remove dke.fdk.nx
$tag @e[type=minecraft:marker,tag=dke.fdk.ax$(i)] remove dke.fdk.nx$(i)
