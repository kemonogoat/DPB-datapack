# Ultimate v155: rayo de aparicion: baja 6 bloques por tick dejando una columna de particulas; a los 4 ticks llega al suelo (sp_hit) / ejecutor: marcador dke.rsb / forzar: automatico (raid/tick)
# Ultimate v172: mientras espera a la particula del pincho (dke.rsw) no baja; a los 30 ticks sale igual / ejecutor: marcador dke.rsb / forzar: automatico
execute if entity @s[tag=dke.rsw] run return run function dke:raid/sp_wait
scoreboard players add @s dke.rpt 1
particle minecraft:end_rod ~ ~-3 ~ 0.04 1.6 0.04 0 10 force @a[distance=..160]
particle minecraft:dust{color:[0.75,0.25,1.0],scale:1.8} ~ ~-3 ~ 0.06 1.6 0.06 0 24 force @a[distance=..160]
particle minecraft:electric_spark ~ ~-3 ~ 0.15 1.6 0.15 0.05 6 force @a[distance=..160]
particle minecraft:reverse_portal ~ ~-3 ~ 0.2 1.6 0.2 0.02 8 force @a[distance=..160]
tp @s ~ ~-6 ~
execute if score @s dke.rpt matches 4.. at @s run function dke:raid/sp_hit
