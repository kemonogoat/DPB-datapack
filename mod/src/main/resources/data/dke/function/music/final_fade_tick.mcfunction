execute as @a[scores={dke.mf=0..}] run function dke:music/final_fade_player
scoreboard players operation $tmp dke.compat = $now dke.compat
scoreboard players operation $tmp dke.compat -= $fft dke.compat
execute if score $tmp dke.compat matches 42.. run function dke:music/final_fade_end
