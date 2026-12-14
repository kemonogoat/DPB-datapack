# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# v230: frame final: el hacha es el modelo 3D (ya clavado); solo grietas. Ejecutor: marcador en C.
# Ultimate v1: la grieta crece con la onda y se difumina
scoreboard players operation $cw dke.ebl = $t dke.ebl
scoreboard players remove $cw dke.ebl 160
scoreboard players set $4 dke.ebl 4
scoreboard players set $2 dke.ebl 2
scoreboard players operation $cp dke.ebl = $t dke.ebl
scoreboard players operation $cp dke.ebl /= $4 dke.ebl
scoreboard players operation $cp dke.ebl %= $2 dke.ebl
function dke:ebl/crack
