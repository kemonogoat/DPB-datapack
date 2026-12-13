# Antigravedad DKE (cristal 'antigrav'): columna de levitacion 9x9 durante 4 s
execute if score $tt dke.f1 matches 1..80 run function dke:crystals/antigrav
execute if score $tt dke.f1 matches 81.. run function dke:f1/tower_end
