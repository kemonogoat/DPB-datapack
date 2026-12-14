# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: la linea sigue el suelo (+-3 bloques) y se para en la pared de la torre destino (dke.fdk.lt) / ejecutor: global (recursivo) / forzar: /function dke:force/furious_disk
execute unless block ~ ~ ~ #dke:osl_soft unless block ~ ~1 ~ #dke:osl_soft unless block ~ ~2 ~ #dke:osl_soft unless block ~ ~3 ~ #dke:osl_soft if entity @e[type=minecraft:marker,tag=dke.fdk.lt,distance=..14,limit=1] run return 0
execute if block ~ ~ ~ #dke:osl_soft unless block ~ ~-1 ~ #dke:osl_soft run return run function dke:fdk/ln_step
execute if block ~ ~ ~ #dke:osl_soft if block ~ ~-1 ~ #dke:osl_soft unless block ~ ~-2 ~ #dke:osl_soft positioned ~ ~-1 ~ run return run function dke:fdk/ln_step
execute if block ~ ~ ~ #dke:osl_soft if block ~ ~-1 ~ #dke:osl_soft if block ~ ~-2 ~ #dke:osl_soft unless block ~ ~-3 ~ #dke:osl_soft positioned ~ ~-2 ~ run return run function dke:fdk/ln_step
execute if block ~ ~ ~ #dke:osl_soft if block ~ ~-1 ~ #dke:osl_soft if block ~ ~-2 ~ #dke:osl_soft if block ~ ~-3 ~ #dke:osl_soft unless block ~ ~-4 ~ #dke:osl_soft positioned ~ ~-3 ~ run return run function dke:fdk/ln_step
execute unless block ~ ~ ~ #dke:osl_soft if block ~ ~1 ~ #dke:osl_soft positioned ~ ~1 ~ run return run function dke:fdk/ln_step
execute unless block ~ ~ ~ #dke:osl_soft unless block ~ ~1 ~ #dke:osl_soft if block ~ ~2 ~ #dke:osl_soft positioned ~ ~2 ~ run return run function dke:fdk/ln_step
execute unless block ~ ~ ~ #dke:osl_soft unless block ~ ~1 ~ #dke:osl_soft unless block ~ ~2 ~ #dke:osl_soft if block ~ ~3 ~ #dke:osl_soft positioned ~ ~3 ~ run return run function dke:fdk/ln_step
function dke:fdk/ln_step
