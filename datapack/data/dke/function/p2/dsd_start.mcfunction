# v320: TRIPLE DIVE + SUPER DIVE como UN solo ataque. Ejecutor: dragon. Arranca el triple dive de TRU.E (bosstime 960); p2/dsd_tick lanza el SUPER DIVE (con rugido) cuando el triple dive termina.
scoreboard players set @s trueEnding_bosstime 960
scoreboard players set $tsd dke.sq 1
# Ultimate v108: activa los efectos de DIVE COMBO (dke:dvx/*) y sus colores. Ejecutor: dragon. Forzar: /function dke:force/dive_combo
scoreboard players set $dvc dke.sq 1
function dke:dvx/colors
