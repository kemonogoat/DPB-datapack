# DPB mod 1.0.69: ATAQUE ANTIGRAVITY | Torres (Chaos Prison y Prime) | id t12
# DPB mod 1.0.69: ATAQUE que hace: columna de levitacion de 9x9 durante 4 s / ejecutor: cristal torre / forzar: /dpb attack cp/t12
# Antigravedad DKE (cristal 'antigrav'): columna de levitacion 9x9 durante 4 s
execute if score $tt dke.f1 matches 1..80 run function dke:crystals/antigrav
execute if score $tt dke.f1 matches 81.. run function dke:f1/tower_end
