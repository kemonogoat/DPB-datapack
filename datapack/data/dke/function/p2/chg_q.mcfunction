# ejecutor: marcador de la rafaga (cada tick)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] run return run kill @s
scoreboard players add @s dke.cgt 1
execute if score @s dke.cgt matches 5 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_s
execute if score @s dke.cgt matches 13 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_s
execute if score @s dke.cgt matches 21 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_m
execute if score @s dke.cgt matches 29 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_s
execute if score @s dke.cgt matches 37 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_l
execute if score @s dke.cgt matches 45 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_m
execute if score @s dke.cgt matches 70.. run kill @s
