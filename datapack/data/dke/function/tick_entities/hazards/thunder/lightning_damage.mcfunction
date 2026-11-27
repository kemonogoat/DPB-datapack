# En F1: al alcanzar a un jugador el rayo provoca una explosion de creeper (con cooldown de 1 s por jugador) en vez de dano de rayo
execute if score $dke.f1 dke.compat matches 1 if entity @s[type=minecraft:player] run return run function dke:f1/hz_hit
execute unless score $dke.f1 dke.compat matches 1 run damage @s 6.0 minecraft:lightning_bolt by @e[type=minecraft:ender_dragon,tag=dke.started,predicate=dke:dragon_lair,limit=1]
execute if score $dke.f1 dke.compat matches 1 run damage @s 12.0 minecraft:lightning_bolt by @e[type=minecraft:ender_dragon,tag=dke.started,predicate=dke:dragon_lair,limit=1]
particle wax_off ~ ~1 ~ 0.3 0.5 0.3 0.05 5 force
