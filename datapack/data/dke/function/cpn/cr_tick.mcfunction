# Ultimate v198: a24: el creeper tira TNT a los 30/70/110/150/190 ticks y desaparece a los 215; si lo matan termina el ataque / ejecutor: dragon / forzar: /function dke:force/cp/a24
execute unless entity @e[type=minecraft:creeper,tag=dke.cpncr,limit=1] run return run function dke:f1/atk_end
scoreboard players add $cc dke.f1 1
execute if score $cc dke.f1 matches 30 as @e[type=minecraft:creeper,tag=dke.cpncr,limit=1] at @s run function dke:cpn/cr_throw
execute if score $cc dke.f1 matches 70 as @e[type=minecraft:creeper,tag=dke.cpncr,limit=1] at @s run function dke:cpn/cr_throw
execute if score $cc dke.f1 matches 110 as @e[type=minecraft:creeper,tag=dke.cpncr,limit=1] at @s run function dke:cpn/cr_throw
execute if score $cc dke.f1 matches 150 as @e[type=minecraft:creeper,tag=dke.cpncr,limit=1] at @s run function dke:cpn/cr_throw
execute if score $cc dke.f1 matches 190 as @e[type=minecraft:creeper,tag=dke.cpncr,limit=1] at @s run function dke:cpn/cr_throw
execute if score $cc dke.f1 matches 215.. as @e[type=minecraft:creeper,tag=dke.cpncr] at @s run particle minecraft:poof ~ ~0.8 ~ 0.4 0.6 0.4 0.05 25 force @a[distance=..96]
execute if score $cc dke.f1 matches 215.. run function dke:f1/atk_end
