# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# Ejecutor: cabeza de laser, en su posicion
# v28: SIN particulas de impacto (ni en bloques ni en entidades). Solo dano y sonido
# dano del laser TE (24 pierce_shield por el dragon, radio 4,5)
execute as @e[distance=..4.5,type=!#true_ending:misc,type=!minecraft:ender_dragon] at @s run function dke:ds/hit_e
# Ultimate v122: grieta roja en el suelo cada 4 ticks (vfx/lng dke.lng.rc). Forzar: /function dke:force/deathstrike
scoreboard players operation $iq dke.ds = $t dke.ds
scoreboard players set $4 dke.ds 4
scoreboard players operation $iq dke.ds %= $4 dke.ds
execute if score $iq dke.ds matches 0 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.rc"]}
