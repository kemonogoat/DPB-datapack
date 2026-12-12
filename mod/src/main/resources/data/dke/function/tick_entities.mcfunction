# DPB mod 1.0.41: fuera colmillos, varas, onda y nubes de aliento de las variantes del DKE (borradas) / ejecutor: entidad dke.ticking / forzar: corre solo
# DPB mod 1.0.39: cristales y tick del dragon pasados a Java (dpb.ai.dragon.DragonTick, dpb.island.EndCrystals) / ejecutor: entidad dke.ticking / forzar: corre solo
# DPB mod 1.0.38: sin encantamientos ni objetos del DKE (borrados para un botin propio) / ejecutor: entidad dke.ticking / forzar: corre solo
execute if entity @s[tag=dke.cleanup_crew] if loaded ~ ~ ~ if score @s dke.cooldown matches 1.. run function dke:tick_entities/clean_island
execute if entity @s[tag=dke.projectile] run function dke:tick_entities/projectile_behavior
execute if entity @s[tag=dke.landmine] run function dke:tick_entities/landmine
execute if entity @s[tag=dke.hazard] run function dke:tick_entities/hazards
execute if entity @s[tag=dke.hz_arm] run function dke:tick_entities/hazards/arm
