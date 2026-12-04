# Ultimate v97 PRUEBA (Ejecutor: jugador. Forzar: este comando): lanza YA el ataque de torre t31 desde una torre al azar (corta el que este en curso). Funciona en "¿?", Chaos Prison y Prime (con torres activas)
execute unless entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run return run tellraw @s {"text":"[DKE] No hay torres (cristales) en la isla","color":"red"}
function dke:f1/tower_end
tag @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,sort=random,limit=1] add dke.f1tower
scoreboard players set $ta dke.f1 31
scoreboard players set $tt dke.f1 0
tellraw @a [{"text":"[Prueba] ","color":"gold"},{"text":"Torre t31","color":"yellow"}]
