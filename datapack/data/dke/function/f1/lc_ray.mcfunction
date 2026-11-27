# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Ultimate v98: copia del raycast del laser de TRU.E (mismo dano y rayo) pero el impacto en el suelo va a f1/lc_hit, sin particulas. Ejecutor: marcador dke.f1lr, posicion = punto del rayo. Forzar: /function dke:force/cp/t31
scoreboard players add temp trueEnding_count 1
execute positioned ~ ~-1 ~ as @e[distance=..1.5,type=!#true_ending:misc,type=!ender_dragon] at @s run function true_ending:boss/laser/hit_entity

scoreboard players operation $lco dke.f1 = temp trueEnding_count
scoreboard players operation $lco dke.f1 %= $2 dke.f1
particle dust{color:[1.000,0.075,0.973],scale:1.3} ~ ~ ~ .3 .3 .3 0 1 force @a[distance=..64]
execute if score $lco dke.f1 matches 0 run particle electric_spark ~ ~ ~ .3 .3 .3 0 1 force @a[distance=..96]
execute if predicate true_ending:chance/2_percent run particle dragon_breath ~ ~ ~ .3 .3 .3 .1 1 force @a[distance=..128]

execute if predicate true_ending:chance/50_percent run particle end_rod ^ ^ ^ ^ ^ ^10000000000000000000000 0.0000000000000000000009 0 force @a[distance=..256]



execute unless block ~ ~ ~ #true_ending:air unless block ~ ~ ~ #true_ending:stops_laser positioned ~ ~1 ~ align y run function dke:f1/lc_hit
execute unless block ~ ~ ~ #true_ending:air unless block ~ ~ ~ #true_ending:stops_laser run scoreboard players set temp trueEnding_count 128

execute if block ~ ~ ~ #true_ending:stops_laser positioned ~ ~1 ~ align y run function dke:f1/lc_hit


execute unless score temp trueEnding_count matches 128.. unless block ~ ~ ~ #true_ending:stops_laser positioned ^ ^ ^1 run function dke:f1/lc_ray



scoreboard players reset temp trueEnding_count