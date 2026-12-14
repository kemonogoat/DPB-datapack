# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: corte: chispas en las 3 torres, lineas cada 2 ticks; si alguien cruza una linea se mueven los 3 (fdk/cross); a los 600 ticks estallan (fdk/shatter) / ejecutor: global (fdk/tick) / forzar: /function dke:force/furious_disk
scoreboard players set $cx dke.fdk 0
scoreboard players operation $m dke.fdk = $t dke.fdk
scoreboard players operation $m dke.fdk %= $2 dke.fdk
scoreboard players operation $m4 dke.fdk = $t dke.fdk
scoreboard players operation $m4 dke.fdk %= $4 dke.fdk
function dke:fdk/cut_one {i:1}
function dke:fdk/cut_one {i:2}
function dke:fdk/cut_one {i:3}
execute if score $cx dke.fdk matches 1 run return run function dke:fdk/cross
execute if score $t dke.fdk matches 600.. run function dke:fdk/shatter
