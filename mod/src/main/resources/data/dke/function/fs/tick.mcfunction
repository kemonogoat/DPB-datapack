# DPB mod 1.0.69: parte de FURIOUS SHOT (Prime)
# FURIOUS SHOT en curso ($fsa >= 1), llamado cada tick desde p2/sched
scoreboard players add $fst dke.fs 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.fs.mark,limit=1] run return run function dke:fs/end
execute if score $fst dke.fs matches 1 as @e[type=minecraft:ender_dragon,tag=dke.fs.mark,limit=1] at @s run function dke:fs/dodge
execute if score $fst dke.fs matches 21 as @e[type=minecraft:ender_dragon,tag=dke.fs.mark,limit=1] at @s run function dke:fs/dodge
execute if score $fst dke.fs matches 41 as @e[type=minecraft:ender_dragon,tag=dke.fs.mark,limit=1] at @s run function dke:fs/dodge
# Ultimate v119: rastro de cada dodge. Forzar: /function dke:force/furious_shot
execute if score $fst dke.fs matches 1..10 as @e[type=minecraft:ender_dragon,tag=dke.fs.mark,limit=1] at @s run function dke:fs/dodge_fx with storage dke:fs fx
execute if score $fst dke.fs matches 21..30 as @e[type=minecraft:ender_dragon,tag=dke.fs.mark,limit=1] at @s run function dke:fs/dodge_fx with storage dke:fs fx
execute if score $fst dke.fs matches 41..50 as @e[type=minecraft:ender_dragon,tag=dke.fs.mark,limit=1] at @s run function dke:fs/dodge_fx with storage dke:fs fx
execute as @e[type=minecraft:shulker,tag=dke.fs.sh] at @s run function dke:fs/sh_tick
# el ultimo grupo nace en el tick 41; su ultimo shulker (indice 2) dispara en el 81 (fuego, desaparece en 101) o su rafaga de hielo acaba en el 101 (desaparece en 121)
execute if score $fst dke.fs matches 125.. run function dke:fs/end
