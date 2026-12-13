# Ultimate v220: enterrado: elige un punto al azar de la isla y viaja bajo tierra hacia el / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players set $ph dke.cbf 3
scoreboard players set $t dke.cbf 0
function dke:cbf/pt_new
scoreboard players set $off dke.cbf -160
data modify storage dke:cbf p.s set value 0.45d
function dke:cbf/go
