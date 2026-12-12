# Ultimate v121: BILINEAR: efectos de la rejilla segun #t ender_bil: aviso (0..19), pulsos y cruces (20..fin). Ejecutor: nucleo. Forzar: /function dke:force/bilinear_bouncing
scoreboard players operation $gt dke.sq = #t ender_bil
execute if score $gt dke.sq matches 0..19 run scoreboard players operation $gd dke.sq = $gt dke.sq
execute if score $gt dke.sq matches 0..19 run scoreboard players add $gd dke.sq 1
execute if score $gt dke.sq matches 0..19 run scoreboard players set $gh dke.sq 90
execute if score $gt dke.sq matches 0..19 run scoreboard players operation $gd dke.sq *= $gh dke.sq
execute if score $gt dke.sq matches 0..19 run scoreboard players set $gh dke.sq 20
execute if score $gt dke.sq matches 0..19 run scoreboard players operation $gd dke.sq /= $gh dke.sq
execute if score $gt dke.sq matches 0..19 store result storage dke:grd w.d int 1 run scoreboard players get $gd dke.sq
execute if score $gt dke.sq matches 0..19 run function dke:grd/bilinear_warn with storage dke:grd w
execute if score $gt dke.sq matches 20.. run function dke:grd/bilinear_act
