# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute if predicate dke:chance/50 run dpbvfx shape glow 1.0 0 [1,0,0] 0,1.5,0,1,1,1,0,1
scoreboard players add @s dke.time 0
scoreboard players add @s dke.time 1
execute if score @s dke.ominous matches 1 if predicate dke:chance/50 run scoreboard players add @s dke.time 1
execute unless entity @e[predicate=dke:end_crystal/laser,tag=dke.charging,limit=1] if score @s dke.time matches 100.. if predicate dke:chance/01 run function dke:crystals/laser/end_crystal_laser_trigger
execute if entity @s[tag=dke.charging] run function dke:crystals/laser/end_crystal_laser_charging