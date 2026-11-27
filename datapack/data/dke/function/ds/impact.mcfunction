# Ejecutor: cabeza de laser, en su posicion
# v28: SIN particulas de impacto (ni en bloques ni en entidades). Solo dano y sonido
# dano del laser TE (24 pierce_shield por el dragon, radio 4,5)
execute as @e[distance=..4.5,type=!#true_ending:misc,type=!minecraft:ender_dragon] at @s run function dke:ds/hit_e
