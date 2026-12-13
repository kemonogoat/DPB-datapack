# Ultimate v172: macro x, y, z: la particula del pincho vuela 8 bloques/tick hacia el inicio del rayo con estela; al llegar (o a los 20 ticks) suelta el rayo (so_hit) / ejecutor: marcador dke.rso / forzar: automatico (raid/tick)
scoreboard players add @s dke.rpt 1
$execute positioned $(x) $(y) $(z) if entity @s[distance=..8.5] run return run function dke:raid/so_hit
$execute if score @s dke.rpt matches 20.. positioned $(x) $(y) $(z) run return run function dke:raid/so_hit
$execute facing $(x) $(y) $(z) run function dke:raid/so_step
