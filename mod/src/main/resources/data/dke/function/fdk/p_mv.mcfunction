# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v208: los discos que ya llegaron cortan su torre mientras esperan (fdk/wait_cut); las lineas solo salen cuando los 3 estan cortando a la vez (fdk/all_arr) / forzar: /function dke:force/furious_disk
# Ultimate v207: viaje de los 3 discos (fdk/mv_one); cuando han llegado los 3, fdk/all_arr / ejecutor: global (fdk/tick) / forzar: /function dke:force/furious_disk
function dke:fdk/mv_one {i:1}
function dke:fdk/mv_one {i:2}
function dke:fdk/mv_one {i:3}
scoreboard players operation $m dke.fdk = $t dke.fdk
scoreboard players operation $m dke.fdk %= $6 dke.fdk
execute if score $m dke.fdk matches 0 at @e[type=minecraft:marker,tag=dke.fdk.c] run playsound minecraft:item.trident.riptide_1 hostile @a[distance=..48] ~ ~ ~ 1.5 0.6
scoreboard players operation $m4 dke.fdk = $t dke.fdk
scoreboard players operation $m4 dke.fdk %= $4 dke.fdk
function dke:fdk/wait_cut {i:1}
function dke:fdk/wait_cut {i:2}
function dke:fdk/wait_cut {i:3}
execute if score $ar1 dke.fdk matches 1 if score $ar2 dke.fdk matches 1 if score $ar3 dke.fdk matches 1 run function dke:fdk/all_arr
