# DPB mod 1.0.57: sin la nube de aliento de vanilla en el choque (el humo, el destello y el rastro los dibuja vfx.client.TeLaser) / ejecutor: punto del choque del laser TRU.E / forzar: /dpb attack cp/a7
# DPB mod 1.0.28: choque del laser de TRU.E sin particulas ni cohete (el estallido lo dibuja el mod); deja el aliento, el dano en area y rompe perlas. Ejecutor: dragon TRU.E, en el bloque del choque. Forzar: el laser de la Chaos Prison




execute positioned ~ ~-1 ~ as @e[distance=..4.5,type=!#true_ending:misc,type=!ender_dragon] at @s run function true_ending:boss/laser/hit_entity
execute if score pearlbreaking trueEnding_settings matches 1 positioned ~ ~ ~ as @e[distance=..5,type=item,nbt={Item:{id:"minecraft:ender_pearl"}}] at @s run function true_ending:other/shatter_ender_pearl
