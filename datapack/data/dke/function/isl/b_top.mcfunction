# Ultimate v163: ISLA JARDIN: quita plantas y convierte pasto, tierra, glowstone y lana de la columna en end stone, con particulas de vez en cuando / ejecutor: servidor, sobre el suelo / forzar: function dke:isl/barren
execute if block ~ ~ ~ #dke:isl_plants run fill ~ ~ ~ ~ ~1 ~ minecraft:air replace #dke:isl_plants
execute unless block ~ ~-1 ~ #dke:isl_soil run return 0
execute store result score #r dke.isl run random value 0..7
execute if score #r dke.isl matches 0 run particle minecraft:block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0.3 0.1 0.3 0 4
execute if score #r dke.isl matches 1 run particle minecraft:reverse_portal ~ ~0.3 ~ 0.2 0.2 0.2 0.02 3
fill ~ ~-5 ~ ~ ~-1 ~ minecraft:end_stone replace #dke:isl_soil
