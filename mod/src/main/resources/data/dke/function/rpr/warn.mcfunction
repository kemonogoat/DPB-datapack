# DPB mod 1.0.69: parte de REAPER (Prime)
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
scoreboard players add $n dke.sq 1
dpbvfx shape glow 0.7 0 [1.0,0.2,0.2] 0,0,0
execute unless block ~ ~ ~ #true_ending:air run return 0
execute unless score $n dke.sq matches 300.. positioned ^ ^ ^1.5 run function dke:rpr/warn
