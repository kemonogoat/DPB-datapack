# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v203: siguiente bloque de la linea: termina en la pared de la torre (4 de alto a <=14 de su eje); si no, sube o baja hasta 3 bloques para seguir el suelo; si no hay suelo cerca (pincho o vacio) sigue a la misma altura / ejecutor: siguiente punto de la linea / forzar: /function dke:force/obsidian_disk
execute unless block ~ ~ ~ #dke:osl_soft unless block ~ ~1 ~ #dke:osl_soft unless block ~ ~2 ~ #dke:osl_soft unless block ~ ~3 ~ #dke:osl_soft if entity @e[type=minecraft:marker,tag=dke.osl.ax2,distance=..14,limit=1] run return 0
execute if block ~ ~ ~ #dke:osl_soft unless block ~ ~-1 ~ #dke:osl_soft run return run function dke:osl/ln_step
execute if block ~ ~ ~ #dke:osl_soft if block ~ ~-1 ~ #dke:osl_soft unless block ~ ~-2 ~ #dke:osl_soft positioned ~ ~-1 ~ run return run function dke:osl/ln_step
execute if block ~ ~ ~ #dke:osl_soft if block ~ ~-1 ~ #dke:osl_soft if block ~ ~-2 ~ #dke:osl_soft unless block ~ ~-3 ~ #dke:osl_soft positioned ~ ~-2 ~ run return run function dke:osl/ln_step
execute if block ~ ~ ~ #dke:osl_soft if block ~ ~-1 ~ #dke:osl_soft if block ~ ~-2 ~ #dke:osl_soft if block ~ ~-3 ~ #dke:osl_soft unless block ~ ~-4 ~ #dke:osl_soft positioned ~ ~-3 ~ run return run function dke:osl/ln_step
execute unless block ~ ~ ~ #dke:osl_soft if block ~ ~1 ~ #dke:osl_soft positioned ~ ~1 ~ run return run function dke:osl/ln_step
execute unless block ~ ~ ~ #dke:osl_soft unless block ~ ~1 ~ #dke:osl_soft if block ~ ~2 ~ #dke:osl_soft positioned ~ ~2 ~ run return run function dke:osl/ln_step
execute unless block ~ ~ ~ #dke:osl_soft unless block ~ ~1 ~ #dke:osl_soft unless block ~ ~2 ~ #dke:osl_soft if block ~ ~3 ~ #dke:osl_soft positioned ~ ~3 ~ run return run function dke:osl/ln_step
function dke:osl/ln_step
