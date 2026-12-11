# Ultimate v155: rayo de aparicion: baja 6 bloques por tick dejando una columna de particulas; a los 4 ticks llega al suelo (sp_hit) / ejecutor: marcador dke.rsb / forzar: automatico (raid/tick)
# Ultimate v172: mientras espera a la particula del pincho (dke.rsw) no baja; a los 30 ticks sale igual / ejecutor: marcador dke.rsb / forzar: automatico
execute if entity @s[tag=dke.rsw] run return run function dke:raid/sp_wait
scoreboard players add @s dke.rpt 1
# DPB mod 1.0.12: sin particulas: el marcador solo baja, el rayo lo dibuja el mod (raid/sp_go) / ejecutor: marcador dke.rsb / forzar: /function dke:force/wave_skip
tp @s ~ ~-6 ~
execute if score @s dke.rpt matches 4.. at @s run function dke:raid/sp_hit
