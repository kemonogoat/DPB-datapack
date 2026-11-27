execute unless entity @s[y=0,dy=400] run return run kill @s
execute at @s run function dke:cb/sl_fall
execute if score @s dke.cba matches 1 at @s run function dke:cb/sl_fall
