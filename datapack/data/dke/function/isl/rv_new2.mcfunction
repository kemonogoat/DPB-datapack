# Ultimate v172: RIO: quita el rio viejo (si hay) y empieza uno nuevo / ejecutor: servidor / forzar: function dke:isl/river_new
execute if score $rvok dke.isl matches 1 run function dke:isl/rv_now {m:2}
function dke:isl/rv_pick
# Ultimate v173: aviso de fin en $rvdn (antes $rvd, que es la distancia del rio) / ejecutor: servidor / forzar: function dke:isl/rv_new2
scoreboard players set $rvdn dke.isl 0
function dke:isl/rv_start {m:1}
