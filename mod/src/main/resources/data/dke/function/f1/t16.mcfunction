execute if score $tt dke.f1 matches 1 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 1..40 run function dke:f1/t1_mark
execute if score $tt dke.f1 matches 41..60 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 61 run function dke:f1/t16_fire
execute if score $tt dke.f1 matches 63.. run function dke:f1/tower_end
execute if score $tt dke.f1 matches 1..60 run function dke:f1/t16_pts
