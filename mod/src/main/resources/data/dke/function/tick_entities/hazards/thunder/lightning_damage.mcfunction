# DPB mod 1.0.43: sin la nube de particulas (wax_off) al golpear / ejecutor: entidad tocada por el rayo / forzar: tocar un rayo en Chaos Prison
# En F1: al alcanzar a un jugador el rayo provoca una explosion de creeper (con cooldown de 1 s por jugador) en vez de dano de rayo
execute if score $dke.f1 dke.compat matches 1 if entity @s[type=minecraft:player] run return run function dke:f1/hz_hit
execute unless score $dke.f1 dke.compat matches 1 run damage @s 6.0 minecraft:lightning_bolt by @e[type=minecraft:ender_dragon,tag=dke.started,predicate=dke:dragon_lair,limit=1]
execute if score $dke.f1 dke.compat matches 1 run damage @s 12.0 minecraft:lightning_bolt by @e[type=minecraft:ender_dragon,tag=dke.started,predicate=dke:dragon_lair,limit=1]
