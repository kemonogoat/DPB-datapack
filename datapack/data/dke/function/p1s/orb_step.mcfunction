# v233: cada tick de la caida (p1i 1..F): giran cada vez mas rapido (3 -> 13 grados/tick) y suben de -2 a +1 bloques respecto a la marca (justo debajo de la galaxia al llegar)
scoreboard players operation $os dke.p1s = $p1i dke.p1s
scoreboard players operation $os dke.p1s *= $k10 dke.p1s
scoreboard players operation $os dke.p1s /= $F dke.p1s
scoreboard players add $os dke.p1s 3
scoreboard players operation $oang dke.p1s += $os dke.p1s
scoreboard players operation $oang dke.p1s %= $360 dke.p1s
scoreboard players operation $oy dke.p1s = $p1i dke.p1s
scoreboard players operation $oy dke.p1s *= $k300 dke.p1s
scoreboard players operation $oy dke.p1s /= $F dke.p1s
scoreboard players remove $oy dke.p1s 200
# v305: el radio de la orbita baja de 30 a 4 bloques (centesimas: 3000 -> 400) mientras giran: se acercan al ojo de ender
scoreboard players operation $otmp dke.p1s = $p1i dke.p1s
scoreboard players operation $otmp dke.p1s *= $k2600 dke.p1s
scoreboard players operation $otmp dke.p1s /= $F dke.p1s
scoreboard players set $or dke.p1s 3000
scoreboard players operation $or dke.p1s -= $otmp dke.p1s
function dke:p1s/orb_move
execute as @e[type=minecraft:item_display,tag=dke.p1sh] at @s run particle minecraft:dust{color:[0.25,0.60,1.0],scale:2.0} ~ ~ ~ 0.3 0.3 0.3 0 4 force @a[distance=..110]
execute as @e[type=minecraft:item_display,tag=dke.p1ns] at @s run particle minecraft:end_rod ~ ~ ~ 0.3 0.3 0.3 0.01 2 force @a[distance=..110]
