# DPB mod 1.0.69: ATAQUE PORTAL | Torres (Chaos Prison y Prime) | id t13
# DPB mod 1.0.69: ATAQUE que hace: teletransporta hasta 3 jugadores junto a otro cristal / ejecutor: cristal torre / forzar: /dpb attack cp/t13
# Portal DKE (cristal 'portal'): teletransporta hasta 3 jugadores junto a otro cristal
execute if score $tt dke.f1 matches 1 run function dke:crystals/portal/trigger
execute if score $tt dke.f1 matches 3.. run function dke:f1/tower_end
