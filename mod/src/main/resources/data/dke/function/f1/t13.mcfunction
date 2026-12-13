# Portal DKE (cristal 'portal'): teletransporta hasta 3 jugadores junto a otro cristal
execute if score $tt dke.f1 matches 1 run function dke:crystals/portal/trigger
execute if score $tt dke.f1 matches 3.. run function dke:f1/tower_end
