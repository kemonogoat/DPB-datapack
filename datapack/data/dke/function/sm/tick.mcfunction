# Ultimate v177: INVOCACION DE CRISTALES: cada tick: perla, linea creciente de la ultima torre activa a la siguiente y espiral con un brazo por torre activa; sin avisos del mod en 200 ticks se apaga / ejecutor: servidor (gate/tick con $sm 1) / forzar: automatico
scoreboard players add $smi dke.sm 1
execute if score $smi dke.sm matches 200.. run return run function dke:sm/end
scoreboard players add $smt dke.sm 1
execute as @e[type=minecraft:marker,tag=dke.smp] at @s run function dke:sm/p_tick
execute if score $smt dke.sm matches 1..39 if entity @e[type=minecraft:marker,tag=dke.smt,limit=1] as @e[type=minecraft:marker,tag=dke.smlast,limit=1] at @s run function dke:sm/line
execute if score $sma dke.sm matches 1.. as @e[type=minecraft:marker,tag=dke.smc,limit=1] at @s run function dke:sm/spiral
