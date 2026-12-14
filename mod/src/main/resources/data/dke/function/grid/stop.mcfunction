# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/stop   Cancela el ataque
scoreboard players set #run ender_grid 0
schedule clear dke:grid/loop
tag @a remove eg_hit
# DPB 1.0: borra la cuadricula del mod
execute in minecraft:the_end run dpbvfx grid 0 0 0 0 0 0 0 000000
