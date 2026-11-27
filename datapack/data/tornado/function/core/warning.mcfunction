# tornado:core/warning   (as core, at core)
# Anillo que marca el radio de captura (10 bloques) + chispas en el centro
scoreboard players set #i tornado_t 0
function tornado:core/ring
particle minecraft:end_rod ~ ~0.2 ~ 1.5 0 1.5 0.02 3 force
