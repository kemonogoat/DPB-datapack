# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# Ultimate v111: un bloque de end stone que apenas se aleja (cae a 1-2 bloques del centro del impacto). Ejecutor: impacto, en el suelo. Forzar: /function dke:force/dive_combo
execute store result storage dke:dvx m.x double 0.01 run random value -12..12
execute store result storage dke:dvx m.z double 0.01 run random value -12..12
execute store result storage dke:dvx m.y double 0.01 run random value 35..60
execute store result storage dke:dvx m.r float 1 run random value 0..359
function dke:dvx/deb_sum with storage dke:dvx m
