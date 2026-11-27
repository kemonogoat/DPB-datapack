scoreboard players set $mst dke.compat 0
scoreboard players set $mdone dke.compat 1
scoreboard players set $ff dke.compat 1
scoreboard players operation $fft dke.compat = $now dke.compat
execute as @a[predicate=dke:in_end] at @s run function dke:music/amb_in
