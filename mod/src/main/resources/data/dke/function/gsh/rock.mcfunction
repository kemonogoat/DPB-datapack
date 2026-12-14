# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Ultimate v113: una roca flotante en un punto al azar a <= 9 bloques del impacto. Ejecutor: dragon en el impacto. Forzar: /function dke:force/gravity_shock
execute store result storage dke:gsh m.x int 1 run random value -9..9
execute store result storage dke:gsh m.z int 1 run random value -9..9
execute store result storage dke:gsh m.r float 1 run random value 0..359
function dke:gsh/rock_sum with storage dke:gsh m
