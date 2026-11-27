# Ultimate v115: extra del rayo en cada paso: nucleo blanco $(cr) y espiral negra $(bk) (ticks 40..43); en 44..46 solo el nucleo, mas fino (se desvanece). Ejecutor: punto del rayo. Forzar: /function dke:force/reaper
scoreboard players set $8 dke.sq 8
scoreboard players operation $q dke.sq = $n dke.sq
scoreboard players operation $q dke.sq %= $8 dke.sq
$execute if score $rp dke.sq matches 40..43 run particle minecraft:dust{color:$(cr),scale:1.3} ~ ~ ~ 0 0 0 0 1 force @a[distance=..250]
$execute if score $rp dke.sq matches 44..46 run particle minecraft:dust{color:$(cr),scale:0.6} ~ ~ ~ 0 0 0 0 1 force @a[distance=..250]
execute if score $rp dke.sq matches 44.. run return 0
$execute if score $q dke.sq matches 0 run particle minecraft:dust{color:$(bk),scale:1.4} ^0.70 ^0.00 ^ 0 0 0 0 1 force @a[distance=..250]
$execute if score $q dke.sq matches 1 run particle minecraft:dust{color:$(bk),scale:1.4} ^0.49 ^0.49 ^ 0 0 0 0 1 force @a[distance=..250]
$execute if score $q dke.sq matches 2 run particle minecraft:dust{color:$(bk),scale:1.4} ^0.00 ^0.70 ^ 0 0 0 0 1 force @a[distance=..250]
$execute if score $q dke.sq matches 3 run particle minecraft:dust{color:$(bk),scale:1.4} ^-0.49 ^0.49 ^ 0 0 0 0 1 force @a[distance=..250]
$execute if score $q dke.sq matches 4 run particle minecraft:dust{color:$(bk),scale:1.4} ^-0.70 ^0.00 ^ 0 0 0 0 1 force @a[distance=..250]
$execute if score $q dke.sq matches 5 run particle minecraft:dust{color:$(bk),scale:1.4} ^-0.49 ^-0.49 ^ 0 0 0 0 1 force @a[distance=..250]
$execute if score $q dke.sq matches 6 run particle minecraft:dust{color:$(bk),scale:1.4} ^-0.00 ^-0.70 ^ 0 0 0 0 1 force @a[distance=..250]
$execute if score $q dke.sq matches 7 run particle minecraft:dust{color:$(bk),scale:1.4} ^0.49 ^-0.49 ^ 0 0 0 0 1 force @a[distance=..250]
