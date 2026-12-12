# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
scoreboard players add @s dke.time 0
scoreboard players add @s dke.time 1
execute if score @s dke.ominous matches 1 if predicate dke:chance/50 run scoreboard players add @s dke.time 1
execute if predicate dke:chance/50 run dpbvfx shape glow 0.8 0 B050C0 0,1.5,0,1,1,1,0.05,1
execute if score @s dke.time matches 300.. if predicate dke:chance/01 as @a[predicate=dke:dragon_lair,gamemode=!creative,gamemode=!spectator,limit=1,sort=random] at @s unless data entity @s active_effects run function dke:crystals/witch/effect
execute on passengers if entity @s[tag=dke.hat.witch] run function dke:compat/yaw_add {d:300}