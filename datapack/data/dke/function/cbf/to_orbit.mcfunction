# Ultimate v220: orbita lenta alrededor del centro de la isla (radio 32, a 22 bloques del suelo de salida) y aparece la vara gigante / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players set $ph dke.cbf 7
scoreboard players set $t dke.cbf 0
scoreboard players operation $py dke.cbf = $gy dke.cbf
scoreboard players add $py dke.cbf 220
execute store result storage dke:cbf p.y double 0.1 run scoreboard players get $py dke.cbf
function dke:cbf/orb_m with storage dke:cbf p
function dke:cbf/or_new
