# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
execute if predicate dke:chance/50 run dpbvfx puff glow ^ ^ ^ 0 0 0 0 1 0.5 [1,0,0]
execute if entity @a[distance=..3,limit=1] run return 0
execute if block ^ ^ ^ #dke:laser_barrier run return 0
execute if entity @s[distance=75..] run return 0
execute unless entity @s[distance=75..] facing entity @p[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair,predicate=dke:on_ground] feet positioned ^ ^ ^0.99 unless block ^ ^ ^ #dke:laser_barrier run function dke:crystals/laser/end_crystal_laser_charging/end_crystal_laser_aim