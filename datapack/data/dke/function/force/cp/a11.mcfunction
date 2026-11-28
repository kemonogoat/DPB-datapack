# Ultimate v88 PRUEBA: lanza YA el ataque del dragon a11 de Chaos Prison (corta el que este en curso). Requiere el dragon en Chaos Prison (dke.phase=1)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1},limit=1] run return run tellraw @s {"text":"[DKE] El dragon tiene que estar en Chaos Prison (dke.phase=1)","color":"red"}
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:f1/atk_end
scoreboard players set $a dke.f1 11
scoreboard players set $t dke.f1 0
scoreboard players set $big dke.f1 1
tellraw @a [{"text":"[Prueba] ","color":"gold"},{"text":"Dragon a11","color":"yellow"}]
