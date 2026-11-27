# Ultimate v115: particulas de la carga en el punto de disparo. Ejecutor: dragon (posicionado en la boca). Forzar: /function dke:force/reaper
particle minecraft:portal ~ ~ ~ 2 2 2 1 8 force @a[distance=..96]
particle minecraft:reverse_portal ~ ~ ~ 0.3 0.3 0.3 0.05 4 force @a[distance=..96]
$particle minecraft:dust{color:$(rc),scale:2.0} ~ ~ ~ 0.6 0.6 0.6 0 4 force @a[distance=..96]
$particle minecraft:dust{color:$(bk),scale:1.6} ~ ~ ~ 0.9 0.9 0.9 0 3 force @a[distance=..96]
execute if score $rp dke.sq matches 39 run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..96]
execute if score $rp dke.sq matches 39 run particle minecraft:end_rod ~ ~ ~ 0 0 0 0.3 16 force @a[distance=..96]
