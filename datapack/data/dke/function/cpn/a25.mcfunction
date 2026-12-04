# Ultimate v198: a25 BEBE JINETE: invoca 1 zombie bebe con un creeper cargado encima que explota a los 10 s (explosion falsa sin romper bloques, cpn/jk_boom) / ejecutor: dragon / forzar: /function dke:force/cp/a25
execute if score $t dke.f1 matches 1 run function dke:cpn/jk_spawn
execute if score $t dke.f1 matches 200 as @e[type=minecraft:creeper,tag=dke.cpnjc,limit=1] at @s run function dke:cpn/jk_boom
execute if score $t dke.f1 matches 5.. unless entity @e[type=minecraft:creeper,tag=dke.cpnjc,limit=1] run function dke:f1/atk_end
