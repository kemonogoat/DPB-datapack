# Ultimate v132: golpe del rayo: 20 de dano y prende fuego al jugador (fuego temporal a sus pies). Ejecutor: jugador. Forzar: /function dke:force/soul_drill
damage @s 20 minecraft:in_fire
execute if block ~ ~ ~ #minecraft:air run setblock ~ ~ ~ minecraft:fire
execute if block ~ ~ ~ minecraft:fire align xyz positioned ~0.5 ~0.5 ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.fi"]}
particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.05 20 force @a[distance=..64]
