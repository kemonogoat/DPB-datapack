# Fuego DKE (cristal 'fiery'): aura de fuego (3 de dano, radio 3,5) durante 4 s
execute if score $tt dke.f1 matches 1..80 run function dke:crystals/fiery
execute if score $tt dke.f1 matches 81.. run function dke:f1/tower_end
