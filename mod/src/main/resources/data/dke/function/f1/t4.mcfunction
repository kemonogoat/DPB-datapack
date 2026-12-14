# DPB mod 1.0.69: ATAQUE OBSIDIAN RING | Torres (Chaos Prison y Prime) | id t4
# DPB mod 1.0.69: ATAQUE que hace: anillo de muros de obsidiana durante 10 s / ejecutor: cristal torre / forzar: /dpb attack cp/t4
# Anillo de obsidiana: 10 s con temporizador propio (wall_tick). El cooldown de torres empieza ya.
execute if score $tt dke.f1 matches 1 run function dke:f1/walls_on
execute if score $tt dke.f1 matches 1 run function dke:f1/tower_end
