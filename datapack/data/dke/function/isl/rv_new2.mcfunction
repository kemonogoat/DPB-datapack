# Ultimate v172: RIO: quita el rio viejo (si hay) y empieza uno nuevo / ejecutor: servidor / forzar: function dke:isl/river_new
execute if score $rvok dke.isl matches 1 run function dke:isl/rv_now {m:2}
function dke:isl/rv_pick
scoreboard players set $rvd dke.isl 0
function dke:isl/rv_start {m:1}
