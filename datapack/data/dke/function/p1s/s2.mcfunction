# Etapa 2 (20 ticks): 1 = suena entity.warden.listening | 20 = empieza a caer la estrella
scoreboard players add $p1q dke.compat 1
execute if score $p1q dke.compat matches 1 at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run function dke:p1s/listen
execute if score $p1q dke.compat matches 1 at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run function dke:p1s/orb_spawn
execute if score $p1q dke.compat matches 20 at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run function dke:p1s/to_s3
