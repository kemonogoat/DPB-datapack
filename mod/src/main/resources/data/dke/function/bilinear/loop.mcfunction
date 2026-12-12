# dke:bilinear/loop  (se re-agenda cada tick mientras #run = 1; sin tick.json)
execute in minecraft:the_end run function dke:bilinear/tick
execute if score #run ender_bil matches 1 run schedule function dke:bilinear/loop 1t replace
