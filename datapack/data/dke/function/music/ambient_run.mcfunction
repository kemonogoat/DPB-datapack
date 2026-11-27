execute as @a[predicate=dke:in_end] run function dke:music/amb_player
execute as @a[predicate=!dke:in_end,scores={dke.ma=0..}] run function dke:music/amb_leave
scoreboard players set $amb dke.compat 1
