# Ultimate v221: orbe rojo del mod que deja rastro de destellos; ejecutor: marcador viajero / forzar: Crystal Raid o Chimera
# ejecutor: particula viajera (marcador), global cada tick. Avanza 1,5 bloques/tick hacia el blaze; al llegar (o a los 200 ticks) entrega 10 hp
scoreboard players add @s dke.lst 1
execute unless entity @e[type=minecraft:blaze,tag=dke.ls.b,limit=1] run return run kill @s
execute if score @s dke.lst matches 200.. run return run function dke:cr/ls_arr
execute if entity @e[type=minecraft:blaze,tag=dke.ls.b,distance=..2.2,limit=1] run return run function dke:cr/ls_arr
execute facing entity @e[type=minecraft:blaze,tag=dke.ls.b,limit=1] eyes run tp @s ^ ^ ^1.5
function dke:dv/c {c:"flash ~ ~ ~ ff1a1a 1.3 8"}
