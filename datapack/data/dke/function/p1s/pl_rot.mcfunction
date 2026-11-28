# Ultimate v155: macro: rotacion de la perla (a = radianes) / ejecutor: perla / forzar: automatico (pl_spin)
$data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,0f,0f],left_rotation:{angle:$(a)f,axis:[0f,1f,0f]},scale:[3f,3f,3f],right_rotation:[0f,0f,0f,1f]}}
