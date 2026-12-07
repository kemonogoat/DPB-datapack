# DPB mod 1.0: solo el contorno del corazon (16 px, linea de 1 pixel cerrada) en rojo brillante aditivo + pixeles sueltos, estela que encoge / ejecutor: marcador viajero / forzar: /function dke:force/crystal_raid_mob_v {v:7}
# Ultimate v221: orbe rojo del mod que deja rastro de destellos; ejecutor: marcador viajero / forzar: Crystal Raid o Chimera
# ejecutor: particula viajera (marcador), global cada tick. Avanza 1,5 bloques/tick hacia el blaze; al llegar (o a los 200 ticks) entrega 10 hp
scoreboard players add @s dke.lst 1
execute unless entity @e[type=minecraft:blaze,tag=dke.ls.b,limit=1] run return run kill @s
execute if score @s dke.lst matches 200.. run return run function dke:cr/ls_arr
execute if entity @e[type=minecraft:blaze,tag=dke.ls.b,distance=..2.2,limit=1] run return run function dke:cr/ls_arr
execute facing entity @e[type=minecraft:blaze,tag=dke.ls.b,limit=1] eyes run tp @s ^ ^ ^1.5
function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ff3355 1 0.85 0.5 7 face"}
execute if score @s dke.lst matches 1.. if predicate dke:chance40 run function dke:dv/c {c:"sparks ~ ~ ~ ff6680 2 0.08 10"}
