# DPB mod 1.0.28: choque del laser de TRU.E sin particulas ni cohete (el estallido lo dibuja el mod); deja el aliento, el dano en area y rompe perlas. Ejecutor: dragon TRU.E, en el bloque del choque. Forzar: el laser de la Chaos Prison
execute if predicate true_ending:chance/10_percent unless entity @e[type=area_effect_cloud,tag=trueEnding_dragonbreath,distance=..3,limit=1] run summon area_effect_cloud ~ ~.2 ~ {potion_duration_scale:0.25,Particle:{type:"block",block_state:{Name:"minecraft:air"}},ReapplicationDelay:20,Radius:4f,RadiusPerTick:0f,Duration:3600,potion_contents:{custom_effects:[{id:"minecraft:instant_damage",amplifier:0,duration:1}]},Tags:["trueEnding_dragonbreath","trueEnding_dragonbreath_temp","trueEnding_dragonbreath_quarter"]}


execute positioned ~ ~.2 ~ run data modify entity @e[sort=nearest,limit=1,type=area_effect_cloud,tag=trueEnding_dragonbreath] Owner set from entity @e[type=ender_dragon,sort=nearest,limit=1] UUID


execute positioned ~ ~-1 ~ as @e[distance=..4.5,type=!#true_ending:misc,type=!ender_dragon] at @s run function true_ending:boss/laser/hit_entity
execute if score pearlbreaking trueEnding_settings matches 1 positioned ~ ~ ~ as @e[distance=..5,type=item,nbt={Item:{id:"minecraft:ender_pearl"}}] at @s run function true_ending:other/shatter_ender_pearl
