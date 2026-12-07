# DPB mod 1.0: el rayo lo dibuja el mod (dpbvfx hazard: haz pixelado, estelas y llamas de 2 bloques que se apagan en menos de 1 s, sin bloques de fuego); el beacon se oculta (escala 0) / ejecutor: rayo dke.hazard.thunder / forzar: automatico en Chaos Prison
execute unless entity @s[tag=dke.hzhid] run data merge entity @s {transformation:{scale:[0f,0f,0f]}}
tag @s add dke.hzhid
execute if score 10tick trueEnding_clock matches 1 run dpbvfx hazard @s c14cff 14
execute if entity @s[tag=dke.hzg] run return 0
execute positioned ~-1 0 ~-1 as @e[type=!#dke:no_knockback,type=!#dke:end_mobs,dx=3,dy=128,dz=3] at @s run function dke:tick_entities/hazards/thunder/lightning_damage
