# ender_attacks:trilinear/loop  (se re-agenda cada tick mientras #run = 1; sin tick.json)
execute in minecraft:the_end run function ender_attacks:trilinear/tick
execute if score #run ender_tri matches 1 run schedule function ender_attacks:trilinear/loop 1t replace
