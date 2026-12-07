# Ultimate v195: rastro de FUEGO (flame + un poco de soul_fire_flame) en vez de las particulas witch; sin dano mientras el rayo se abre desde el centro (dke.hzg) / ejecutor: rayo dke.hazard.thunder / forzar: automatico en Chaos Prison
execute positioned over motion_blocking run particle minecraft:flame ~ ~0.2 ~ 0.8 0.4 0.8 0.02 5 force
execute positioned over motion_blocking run particle minecraft:soul_fire_flame ~ ~0.2 ~ 0.6 0.3 0.6 0.01 1 force
# DPB mod 1.0: beacon de siempre con estela de fuego morado de 3 bloques (cada bloque se apaga en 7 ticks; el mod quita tambien el fuego que se extienda) / ejecutor: rayo dke.hazard.thunder / forzar: automatico en Chaos Prison
execute positioned over motion_blocking run dpbhook fire ~ ~ ~ 7
execute if entity @s[tag=dke.hzg] run return 0
execute positioned ~-1 0 ~-1 as @e[type=!#dke:no_knockback,type=!#dke:end_mobs,dx=3,dy=128,dz=3] at @s run function dke:tick_entities/hazards/thunder/lightning_damage
