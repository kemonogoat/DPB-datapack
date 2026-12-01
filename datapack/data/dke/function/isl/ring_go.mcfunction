# Ultimate v164: ISLA JARDIN: macro: recorre los N puntos del anillo; cada paso gira a grados con rotated (centro 0 0 0) / ejecutor: servidor en el centro de la isla / forzar: function dke:isl/green
$execute positioned ^ ^ ^$(r) run function dke:isl/col
scoreboard players remove #n dke.isl 1
$execute if score #n dke.isl matches 1.. rotated ~$(a) 0 run function dke:isl/ring_go {r:$(r),a:$(a)}
