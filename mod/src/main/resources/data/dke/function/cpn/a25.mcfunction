# DPB mod 1.0.69: ATAQUE BABY JOCKEY | Chaos Prison (fase 1) | id a25
# DPB mod 1.0.69: ATAQUE que hace: zombie bebe con creeper cargado que explota a los 10 s / ejecutor: dragon / forzar: /dpb attack cp/a25
# Ultimate v198: a25 BEBE JINETE: invoca 1 zombie bebe con un creeper cargado encima que explota a los 10 s (explosion falsa sin romper bloques, cpn/jk_boom) / ejecutor: dragon / forzar: /function dke:force/cp/a25
execute if score $t dke.f1 matches 1 run function dke:cpn/jk_spawn
execute if score $t dke.f1 matches 200 as @e[type=minecraft:creeper,tag=dke.cpnjc,limit=1] at @s run function dke:cpn/jk_boom
execute if score $t dke.f1 matches 5.. unless entity @e[type=minecraft:creeper,tag=dke.cpnjc,limit=1] run function dke:f1/atk_end
