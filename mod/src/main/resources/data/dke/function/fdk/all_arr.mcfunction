# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: los 3 discos han llegado: $n + 1, corte ($ph 3, 600 ticks); si $n <= 3 cada uno marca la linea a la punta siguiente (dke.fdk.nx1..3) / ejecutor: global (fdk/p_mv) / forzar: /function dke:force/furious_disk
scoreboard players add $n dke.fdk 1
scoreboard players set $ph dke.fdk 3
scoreboard players set $t dke.fdk 0
scoreboard players set $ln dke.fdk 0
tag @a remove dke.fdk.hit
execute if score $n dke.fdk matches 4.. run return 0
function dke:fdk/aim_s {i:1,tg:"nx",d:1}
function dke:fdk/aim_s {i:2,tg:"nx",d:1}
function dke:fdk/aim_s {i:3,tg:"nx",d:1}
scoreboard players set $ln dke.fdk 1
