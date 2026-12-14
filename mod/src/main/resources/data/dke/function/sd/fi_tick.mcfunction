# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v132: apaga el fuego temporal del rayo a los 15 ticks. Ejecutor: marcador dke.sd.fi (compat/phase_tick). Forzar: /function dke:force/soul_drill
scoreboard players add @s dke.sd 1
execute if score @s dke.sd matches 15.. if block ~ ~ ~ minecraft:fire run setblock ~ ~ ~ minecraft:air
execute if score @s dke.sd matches 15.. run kill @s
