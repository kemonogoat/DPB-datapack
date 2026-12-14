# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v132: golpe del rayo: 20 de dano y prende fuego al jugador (fuego temporal a sus pies). Ejecutor: jugador. Forzar: /function dke:force/soul_drill
damage @s 20 minecraft:in_fire
execute if block ~ ~ ~ #minecraft:air run setblock ~ ~ ~ minecraft:fire
execute if block ~ ~ ~ minecraft:fire align xyz positioned ~0.5 ~0.5 ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.fi"]}
dpbvfx puff flame ~ ~1 ~ 0.3 0.5 0.3 0.05 20 1 FF8A2A
