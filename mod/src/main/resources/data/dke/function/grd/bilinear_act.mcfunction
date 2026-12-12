# Ultimate v121: BILINEAR: posicion del pulso (d va y vuelve 0..90 a 3 bloques/tick, y oscila -12..11) y cada 10 ticks los cruces. Ejecutor: nucleo. Forzar: /function dke:force/bilinear_bouncing
scoreboard players operation $gd dke.sq = $gt dke.sq
scoreboard players set $gh dke.sq 3
scoreboard players operation $gd dke.sq *= $gh dke.sq
scoreboard players set $gh dke.sq 180
scoreboard players operation $gd dke.sq %= $gh dke.sq
scoreboard players remove $gd dke.sq 90
execute if score $gd dke.sq matches ..-1 run scoreboard players operation $gd dke.sq *= $-1 dke.sq
execute store result storage dke:grd w.d int 1 run scoreboard players get $gd dke.sq
scoreboard players operation $gy dke.sq = $gt dke.sq
scoreboard players set $gh dke.sq 24
scoreboard players operation $gy dke.sq %= $gh dke.sq
scoreboard players remove $gy dke.sq 12
execute store result storage dke:grd w.y int 1 run scoreboard players get $gy dke.sq
function dke:grd/bilinear_pulse with storage dke:grd w
scoreboard players operation $gq dke.sq = $gt dke.sq
scoreboard players set $gh dke.sq 10
scoreboard players operation $gq dke.sq %= $gh dke.sq
execute if score $gq dke.sq matches 0 run function dke:grd/bilinear_cross
