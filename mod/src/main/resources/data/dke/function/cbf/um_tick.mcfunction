# Ultimate v220: aviso del fireshot vertical: a los 8 ticks sale el disparo hacia arriba (dke.cbf.up) / ejecutor: marcador dke.cbf.um / forzar: /function dke:force/chimera_fire
scoreboard players add @s dke.cbf 1
execute if score @s dke.cbf matches 8.. run function dke:cbf/up_new
execute if score @s dke.cbf matches 8.. run kill @s
