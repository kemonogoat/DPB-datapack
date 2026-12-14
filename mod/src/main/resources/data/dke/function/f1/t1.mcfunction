# DPB mod 1.0.69: ATAQUE TOWER SONIC | Torres (Chaos Prison y Prime) | id t1
# DPB mod 1.0.69: ATAQUE que hace: marca que sigue al jugador por el suelo y sonic boom desde la torre / ejecutor: cristal torre / forzar: /dpb attack cp/t1
execute if score $tt dke.f1 matches 1 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 1..40 run function dke:f1/t1_mark
execute if score $tt dke.f1 matches 41..60 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 61 run function dke:f1/t1_fire
execute if score $tt dke.f1 matches 63.. run function dke:f1/tower_end
