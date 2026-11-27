# ender_attacks:grid/loop  (se re-agenda cada tick mientras #run = 1; sin tick.json)
execute in minecraft:the_end run function ender_attacks:grid/tick
execute if score #run ender_grid matches 1 run schedule function ender_attacks:grid/loop 1t replace
