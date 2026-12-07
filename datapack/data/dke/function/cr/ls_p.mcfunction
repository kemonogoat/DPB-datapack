# DPB mod 1.0: corazon de 16 px solido con contorno (sin huecos) y mezcla normal (menos intenso), estela que encoge / ejecutor: marcador viajero / forzar: /function dke:force/crystal_raid_mob_v {v:7}
# Ultimate v235: corazon pixelado (ls_heart, deja estela de corazones que se apagan) + orbe rojo pixelado (ls_orb) en vez del destello / ejecutor: marcador viajero / forzar: /function dke:force/crystal_raid_mob_v {v:7}
# Ultimate v221: orbe rojo del mod que deja rastro de destellos; ejecutor: marcador viajero / forzar: Crystal Raid o Chimera
# ejecutor: particula viajera (marcador), global cada tick. Avanza 1,5 bloques/tick hacia el blaze; al llegar (o a los 200 ticks) entrega 10 hp
scoreboard players add @s dke.lst 1
execute unless entity @e[type=minecraft:blaze,tag=dke.ls.b,limit=1] run return run kill @s
execute if score @s dke.lst matches 200.. run return run function dke:cr/ls_arr
execute if entity @e[type=minecraft:blaze,tag=dke.ls.b,distance=..2.2,limit=1] run return run function dke:cr/ls_arr
execute facing entity @e[type=minecraft:blaze,tag=dke.ls.b,limit=1] eyes run tp @s ^ ^ ^1.5
function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ffffff 1 0.75 0.45 7 face_alpha"}
function dke:dv/c {c:"sprite ~ ~ ~ ls_orb ffffff 1 0.4 0.4 2 face_alpha"}
