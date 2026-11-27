# tornado:core/active   (as core, at core)

# Columna visual: embudo que se ensancha con la altura (core/column, generado)
function tornado:core/column
particle minecraft:campfire_cosy_smoke ~ ~0.3 ~ 1.2 0.1 1.2 0.01 1 force

# Succion visual (radio 10, solo particulas, no hace nada). Ver suck/tick
function tornado:suck/tick

# Anillo en el suelo (10 bloques) siempre visible mientras el tornado esta activo
function tornado:core/ring_live

# Captura: jugadores a 10 bloques o menos (v276: radio x2) del centro (no hace falta estar dentro del embudo)
# que no estan ya capturados ni son inmunes. El radio debe coincidir con el del anillo (core/ring, core/ring_live)
execute as @a[gamemode=!spectator,distance=..10,tag=!tornado_caught] unless score @s tornado_imm matches 1.. at @s run function tornado:core/capture
