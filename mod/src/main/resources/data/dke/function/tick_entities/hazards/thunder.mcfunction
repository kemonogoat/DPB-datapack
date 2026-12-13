# Ultimate v195: rastro de FUEGO (flame + un poco de soul_fire_flame) en vez de las particulas witch; sin dano mientras el rayo se abre desde el centro (dke.hzg) / ejecutor: rayo dke.hazard.thunder / forzar: automatico en Chaos Prison
# DPB mod 1.0.2i: sin particulas vanilla de fuego naranja/azul: las brasas moradas/rosas las suelta el mod (pilar de luz)
# DPB mod 1.0.2g: estela de fuego morado del mod por el suelo (como el aura del Final Roar), sin fuego de verdad; se renueva cada tick y se apaga sola 10 ticks despues / ejecutor: rayo dke.hazard.thunder / forzar: automatico en Chaos Prison
# DPB mod 1.0.2g: el doble de ancha y larga (tamano 2); con el dragon liberado (rayos desestabilizados) aun mas larga y alta (3)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.freed,limit=1] run dpbvfx firetrail @s 10 2
execute if entity @e[type=minecraft:ender_dragon,tag=dke.freed,limit=1] run dpbvfx firetrail @s 10 3
# DPB mod 1.0.56: el rayo que gira alrededor del centro, rehecho: linea fina VFX (vfx.client.CpLasers, lines hzray) desde el suelo hacia arriba; si un jugador esta en su columna de 3x3, sale el laser grueso dorado de beams recursos (se quito el pilar de luz con helices) / ejecutor: rayo dke.hazard.thunder / forzar: automatico en Chaos Prison
execute positioned over motion_blocking rotated 0 -90 run dpbvfx lines hzray ~ ~ ~ 200 0 d45cff 3
execute if entity @s[tag=dke.hzg] run return 0
execute positioned ~-1 0 ~-1 as @e[type=!#dke:no_knockback,type=!#dke:end_mobs,dx=3,dy=128,dz=3] at @s run function dke:tick_entities/hazards/thunder/lightning_damage
