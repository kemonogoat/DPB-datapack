# Ultimate v195: rastro de FUEGO (flame + un poco de soul_fire_flame) en vez de las particulas witch; sin dano mientras el rayo se abre desde el centro (dke.hzg) / ejecutor: rayo dke.hazard.thunder / forzar: automatico en Chaos Prison
execute positioned over motion_blocking run particle minecraft:flame ~ ~0.2 ~ 0.8 0.4 0.8 0.02 5 force
execute positioned over motion_blocking run particle minecraft:soul_fire_flame ~ ~0.2 ~ 0.6 0.3 0.6 0.01 1 force
# DPB mod 1.0.2g: estela de fuego morado del mod por el suelo (como el aura del Final Roar), sin fuego de verdad; se renueva cada tick y se apaga sola 10 ticks despues / ejecutor: rayo dke.hazard.thunder / forzar: automatico en Chaos Prison
# DPB mod 1.0.2g: el doble de ancha y larga (tamano 2); con el dragon liberado (rayos desestabilizados) aun mas larga y alta (3)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.freed,limit=1] run dpbvfx firetrail @s 10 2
execute if entity @e[type=minecraft:ender_dragon,tag=dke.freed,limit=1] run dpbvfx firetrail @s 10 3
# DPB mod 1.0.2h: pilar de luz de 500 bloques en lugar del modelo de beacon (chispas de corte en el suelo)
dpbvfx pillar @s d45cff
execute if entity @s[tag=dke.hzg] run return 0
execute positioned ~-1 0 ~-1 as @e[type=!#dke:no_knockback,type=!#dke:end_mobs,dx=3,dy=128,dz=3] at @s run function dke:tick_entities/hazards/thunder/lightning_damage
