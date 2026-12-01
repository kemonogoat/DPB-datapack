# Ultimate v163: ISLA JARDIN: cada tick mientras cambia la isla: $st 1 anillo (pasto 1 bloque/tick, end stone 0,5 bloques/tick hasta el radio 139), $st 2 barrido final por filas (6 por tick) / ejecutor: servidor (gate/tick) / forzar: function dke:isl/green
execute if score $w dke.isl matches 1.. run return run scoreboard players remove $w dke.isl 1
execute if score $st dke.isl matches 2 run return run function dke:isl/sweep
function dke:isl/ring
execute if score $md dke.isl matches 1 run function dke:isl/ring
execute if score $r dke.isl matches 279.. run function dke:isl/sweep_start
