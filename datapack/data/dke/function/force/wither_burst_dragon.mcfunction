# forzar DRAGON: wither_burst (v299). Solo con el ciclo f1 activo en la Chaos Prison
execute unless score $init dke.f1 matches 1 run return run tellraw @s {"text":"El ciclo de ataques no esta activo (solo en la Chaos Prison).","color":"red"}
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1},limit=1] run return run tellraw @s {"text":"El dragon no esta en la Chaos Prison.","color":"red"}
scoreboard players set $hr dke.f1 0
scoreboard players set $a dke.f1 14
scoreboard players set $t dke.f1 0
