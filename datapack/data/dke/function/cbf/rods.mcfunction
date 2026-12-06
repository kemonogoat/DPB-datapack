# Ultimate v220: 10 varas de blaze (sprite 2D de 1 pixel) enterradas a medias en un anillo de 6-10 bloques; salen del suelo en 8 ticks (cbf/rd_tick) / ejecutor: posicion del suelo / forzar: /function dke:force/chimera_fire
data modify storage dke:cbf rr.a set value 0
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
data modify storage dke:cbf rr.a set value 36
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
data modify storage dke:cbf rr.a set value 72
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
data modify storage dke:cbf rr.a set value 108
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
data modify storage dke:cbf rr.a set value 144
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
data modify storage dke:cbf rr.a set value 180
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
data modify storage dke:cbf rr.a set value 216
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
data modify storage dke:cbf rr.a set value 252
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
data modify storage dke:cbf rr.a set value 288
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
data modify storage dke:cbf rr.a set value 324
execute store result storage dke:cbf rr.r int 1 run random value 6..10
execute store result storage dke:cbf rr.y int 1 run random value 0..359
function dke:cbf/rod with storage dke:cbf rr
