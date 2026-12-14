# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
tag @s add dke.firing
dpbvfx puff glow ^ ^ ^ 0.2 0.2 0.2 0 2 0.5 [1,0,0]
dpbvfx puff spark ^ ^ ^ 0.1 0.1 0.1 0.01 1 1 FFFFFF
execute if entity @a[distance=..1.5,limit=1] run function dke:crystals/laser/end_crystal_laser_charging/end_crystal_laser_fire/end_crystal_laser_hit
execute if entity @s[distance=150..] run function dke:crystals/laser/end_crystal_laser_charging/end_crystal_laser_fire/end_crystal_laser_hit
execute if block ^ ^ ^ #dke:laser_barrier run function dke:crystals/laser/end_crystal_laser_charging/end_crystal_laser_fire/end_crystal_laser_hit
execute unless entity @s[distance=150..] positioned ^ ^ ^0.99 run function dke:crystals/laser/end_crystal_laser_charging/end_crystal_laser_fire