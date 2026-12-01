# Ultimate v163: ISLA JARDIN: macro: recorre los N puntos del anillo girando el marcador a grados por paso / ejecutor: marcador dke.isl.c / forzar: function dke:isl/green
$tp @s ~ ~ ~ ~$(a) 0
$execute at @s positioned ^ ^ ^$(r) run function dke:isl/col
scoreboard players remove #n dke.isl 1
$execute if score #n dke.isl matches 1.. run function dke:isl/ring_go {r:$(r),a:$(a)}
