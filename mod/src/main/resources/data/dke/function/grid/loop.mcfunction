# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/loop  (se re-agenda cada tick mientras #run = 1; sin tick.json)
execute in minecraft:the_end run function dke:grid/tick
execute if score #run ender_grid matches 1 run schedule function dke:grid/loop 1t replace
