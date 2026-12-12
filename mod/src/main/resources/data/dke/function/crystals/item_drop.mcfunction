# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
scoreboard players add @s dke.time 0
dpbvfx shape spark 1 0 A0E8FF 0,1,0,1,1.5,1,0.05,5
execute unless entity @s[tag=dke.charging] if score @s dke.time matches 300.. if predicate dke:chance/01 run function dke:crystals/item_drop/trigger
execute if entity @s[tag=dke.charging] at @a[predicate=dke:dragon_lair] run dpbvfx shape spark 1 0 A0E8FF 0,1,0,0.3,0.5,0.3,0.05,2
execute if entity @s[tag=dke.charging] if score @s dke.time matches 40.. if predicate dke:chance/05 run function dke:crystals/item_drop/activate
scoreboard players add @s dke.time 1
execute if score @s dke.ominous matches 1 if predicate dke:chance/50 run scoreboard players add @s dke.time 1
execute on passengers if entity @s[tag=dke.hat.item_drop] run function dke:compat/yaw_add {d:-400}