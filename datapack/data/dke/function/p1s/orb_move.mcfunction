# v233: coloca fragmento (angulo $oang) y estrella (+180) en su orbita alrededor de la columna de la galaxia, radio $or (v305: 30 -> 4), altura $oy (centesimas, relativa a la marca)
execute store result storage dke:p1s o.y double 0.01 run scoreboard players get $oy dke.p1s
execute store result storage dke:p1s o.r double 0.01 run scoreboard players get $or dke.p1s
execute store result storage dke:p1s o.a int 1 run scoreboard players get $oang dke.p1s
scoreboard players operation $oa2 dke.p1s = $oang dke.p1s
scoreboard players add $oa2 dke.p1s 180
scoreboard players operation $oa2 dke.p1s %= $360 dke.p1s
execute store result storage dke:p1s o.b int 1 run scoreboard players get $oa2 dke.p1s
function dke:p1s/orb_pos with storage dke:p1s o
