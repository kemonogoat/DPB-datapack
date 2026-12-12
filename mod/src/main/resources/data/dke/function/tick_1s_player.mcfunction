execute if entity @s[tag=dke.grounded] run function dke:tick_1s_player/forced_land_countdown
execute unless predicate dke:enchantments/dragonsight if predicate dke:extreme_night_vision run effect clear @s night_vision
# v34: sin vision nocturna durante la pelea (queda 1 s y se apaga); no afecta a quien lleve Dragonsight
execute unless score $seq dke.compat matches 1 if entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] unless predicate dke:enchantments/dragonsight if predicate dke:nv_long run function dke:nv_cut
