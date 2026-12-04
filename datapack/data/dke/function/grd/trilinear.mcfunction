# Ultimate v121: TRILINEAR: efectos de la rejilla segun #t ender_tri: aviso (0..19), pulsos y cruces (20..fin). Ejecutor: nucleo. Forzar: /function dke:force/trilinear_bouncing
scoreboard players operation $gt dke.sq = #t ender_tri
execute if score $gt dke.sq matches 0..19 run scoreboard players operation $gd dke.sq = $gt dke.sq
execute if score $gt dke.sq matches 0..19 run scoreboard players add $gd dke.sq 1
execute if score $gt dke.sq matches 0..19 run scoreboard players set $gh dke.sq 40
execute if score $gt dke.sq matches 0..19 run scoreboard players operation $gd dke.sq *= $gh dke.sq
execute if score $gt dke.sq matches 0..19 run scoreboard players set $gh dke.sq 20
execute if score $gt dke.sq matches 0..19 run scoreboard players operation $gd dke.sq /= $gh dke.sq
execute if score $gt dke.sq matches 0..19 store result storage dke:grd w.d int 1 run scoreboard players get $gd dke.sq
execute if score $gt dke.sq matches 0..19 run function dke:grd/trilinear_warn with storage dke:grd w
execute if score $gt dke.sq matches 20.. run function dke:grd/trilinear_act
