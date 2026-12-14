# DPB mod 1.0.69: ATAQUE TOWER SONIC x2 | Torres (Chaos Prison y Prime) | id t7
# DPB mod 1.0.69: ATAQUE que hace: dos sonic booms seguidos como t1 / ejecutor: cristal torre / forzar: /dpb attack cp/t7
execute if score $tt dke.f1 matches 1 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 1..40 run function dke:f1/t1_mark
execute if score $tt dke.f1 matches 41..60 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 61 run function dke:f1/t1_fire
execute if score $tt dke.f1 matches 64 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 64..103 run function dke:f1/t1_mark
execute if score $tt dke.f1 matches 104..123 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 124 run function dke:f1/t1_fire
execute if score $tt dke.f1 matches 127 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 127..166 run function dke:f1/t1_mark
execute if score $tt dke.f1 matches 167..186 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 187 run function dke:f1/t1_fire
execute if score $tt dke.f1 matches 190.. run function dke:f1/tower_end
