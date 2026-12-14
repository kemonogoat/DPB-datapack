# DPB mod 1.0.69: parte de REAPER (Prime)
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v115: extra del rayo en cada paso: nucleo blanco $(cr) y espiral negra $(bk) (ticks 40..43); en 44..46 solo el nucleo, mas fino (se desvanece). Ejecutor: punto del rayo. Forzar: /function dke:force/reaper
scoreboard players set $8 dke.sq 8
scoreboard players operation $q dke.sq = $n dke.sq
scoreboard players operation $q dke.sq %= $8 dke.sq
$execute if score $rp dke.sq matches 40..43 run dpbvfx shape glow 1.3 0 $(cr) 0,0,0
$execute if score $rp dke.sq matches 44..46 run dpbvfx shape glow 0.6 0 $(cr) 0,0,0
execute if score $rp dke.sq matches 44.. run return 0
$execute if score $q dke.sq matches 0 run dpbvfx puff glow ^0.70 ^0.00 ^ 0 0 0 0 1 1.4 $(bk)
$execute if score $q dke.sq matches 1 run dpbvfx puff glow ^0.49 ^0.49 ^ 0 0 0 0 1 1.4 $(bk)
$execute if score $q dke.sq matches 2 run dpbvfx puff glow ^0.00 ^0.70 ^ 0 0 0 0 1 1.4 $(bk)
$execute if score $q dke.sq matches 3 run dpbvfx puff glow ^-0.49 ^0.49 ^ 0 0 0 0 1 1.4 $(bk)
$execute if score $q dke.sq matches 4 run dpbvfx puff glow ^-0.70 ^0.00 ^ 0 0 0 0 1 1.4 $(bk)
$execute if score $q dke.sq matches 5 run dpbvfx puff glow ^-0.49 ^-0.49 ^ 0 0 0 0 1 1.4 $(bk)
$execute if score $q dke.sq matches 6 run dpbvfx puff glow ^-0.00 ^-0.70 ^ 0 0 0 0 1 1.4 $(bk)
$execute if score $q dke.sq matches 7 run dpbvfx puff glow ^0.49 ^-0.49 ^ 0 0 0 0 1 1.4 $(bk)
