# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# Ultimate v109: un bloque de end stone grande con brillo rosa (armor stand invisible + item_display a 1,7x con Glowing) con velocidad al azar hacia arriba y fuera, mas esparcido. Ejecutor: impacto, en el suelo. Forzar: /function dke:force/dive_combo
execute store result storage dke:dvx m.x double 0.01 run random value -95..95
execute store result storage dke:dvx m.z double 0.01 run random value -95..95
execute store result storage dke:dvx m.y double 0.01 run random value 50..90
execute store result storage dke:dvx m.r float 1 run random value 0..359
function dke:dvx/deb_sum with storage dke:dvx m
