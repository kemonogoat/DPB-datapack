# DPB mod 1.0.69: parte de ABYSSAL CHARGES (Prime)
# ejecutor: marcador de la rafaga (cada tick)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run return run kill @s
scoreboard players add @s dke.cgt 1
execute if score @s dke.cgt matches 5 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_s
execute if score @s dke.cgt matches 13 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_s
execute if score @s dke.cgt matches 21 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_m
execute if score @s dke.cgt matches 29 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_s
execute if score @s dke.cgt matches 37 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_l
execute if score @s dke.cgt matches 45 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_shot_m
# Ultimate v118: carga en el dragon antes de cada disparo (2 ticks antes) y al principio. Forzar: /function dke:p2/chg_go (como dragon: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_go)
execute if score @s dke.cgt matches 1..4 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s positioned ~ ~2 ~ run function dke:vfx/conv with storage dke:chg fx
execute if score @s dke.cgt matches 11..12 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s positioned ~ ~2 ~ run function dke:vfx/conv with storage dke:chg fx
execute if score @s dke.cgt matches 19..20 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s positioned ~ ~2 ~ run function dke:vfx/conv with storage dke:chg fx
execute if score @s dke.cgt matches 27..28 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s positioned ~ ~2 ~ run function dke:vfx/conv with storage dke:chg fx
execute if score @s dke.cgt matches 35..36 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s positioned ~ ~2 ~ run function dke:vfx/conv with storage dke:chg fx
execute if score @s dke.cgt matches 43..44 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s positioned ~ ~2 ~ run function dke:vfx/conv with storage dke:chg fx
execute if score @s dke.cgt matches 70.. run kill @s
