# DPB mod 1.0.38: sin encantamientos ni objetos del DKE (borrados para un botin propio) / ejecutor: cada jugador / forzar: corre solo
execute if entity @s[tag=dke.grounded] run function dke:tick_1s_player/forced_land_countdown
execute if predicate dke:extreme_night_vision run effect clear @s night_vision
# v34: sin vision nocturna durante la pelea (queda 1 s y se apaga); no afecta a quien lleve Dragonsight
execute unless score $seq dke.compat matches 1 if entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] if predicate dke:nv_long run function dke:nv_cut
