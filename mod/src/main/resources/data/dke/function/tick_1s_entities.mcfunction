# DPB mod 1.0.39: cristales y tick del dragon pasados a Java (dpb.ai.dragon.DragonTick, dpb.island.EndCrystals) / ejecutor: entidad dke.ticking / forzar: corre solo
execute if entity @s[type=minecraft:enderman] run function dke:tick_1s_entities/enderman_behavior
execute if entity @s[tag=dke.igloo] run function dke:tick_1s_entities/igloo_behavior