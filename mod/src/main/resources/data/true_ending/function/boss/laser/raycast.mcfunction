# DPB mod 1.0.28: raycast del laser de TRU.E sin particulas (lo dibuja el mod en laser/init); hace el dano y para en el primer bloque. Ejecutor: dragon TRU.E, avanzando por el laser. Forzar: el laser de la Chaos Prison
scoreboard players add temp trueEnding_count 1
execute positioned ~ ~-1 ~ as @e[distance=..1.5,type=!#true_ending:misc,type=!ender_dragon] at @s run function true_ending:boss/laser/hit_entity





execute unless block ~ ~ ~ #true_ending:air unless block ~ ~ ~ #true_ending:stops_laser positioned ~ ~1 ~ align y run function true_ending:boss/laser/hit
execute unless block ~ ~ ~ #true_ending:air unless block ~ ~ ~ #true_ending:stops_laser run scoreboard players set temp trueEnding_count 128

execute if block ~ ~ ~ #true_ending:stops_laser positioned ~ ~1 ~ align y run function true_ending:boss/laser/hit


execute unless score temp trueEnding_count matches 128.. unless block ~ ~ ~ #true_ending:stops_laser positioned ^ ^ ^1 run function true_ending:boss/laser/raycast



scoreboard players reset temp trueEnding_count