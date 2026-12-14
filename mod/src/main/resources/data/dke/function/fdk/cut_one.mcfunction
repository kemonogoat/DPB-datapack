# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# DPB mod 1.0.16: cada cuanto se redibuja la linea ($m12: cada 12 ticks; el mod la mantiene entre medias) y un tramo por cada 2 bloques ($e2) / ejecutor: igual que antes / forzar: /function dke:force/furious_disk
# Ultimate v207: disco $(i) cortando su torre y, si toca, linea hacia dke.fdk.nx$(i) (marcado temporal dke.fdk.lt) / ejecutor: global (fdk/p_cut) / forzar: /function dke:force/furious_disk
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] facing entity @e[type=minecraft:marker,tag=dke.fdk.ax$(i),limit=1] feet rotated ~ 0 positioned ^ ^ ^4.85 run function dke:fdk/cut_fx
execute unless score $ln dke.fdk matches 1 run return 0
execute unless score $m dke.fdk matches 0 run return 0
$tag @e[type=minecraft:marker,tag=dke.fdk.nx$(i)] add dke.fdk.lt
scoreboard players set $ls dke.fdk 200
scoreboard players set $12 dke.fdk 12
scoreboard players set $2 dke.fdk 2
scoreboard players operation $m12 dke.fdk = $t dke.fdk
scoreboard players operation $m12 dke.fdk %= $12 dke.fdk
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] positioned ~ ~-1 ~ facing entity @e[type=minecraft:marker,tag=dke.fdk.nx$(i),limit=1] feet rotated ~ 0 run function dke:fdk/ln_step
tag @e[type=minecraft:marker,tag=dke.fdk.lt] remove dke.fdk.lt
