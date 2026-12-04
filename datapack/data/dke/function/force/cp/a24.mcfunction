# Ultimate v198 PRUEBA: lanza YA el ataque nuevo del dragon a24 de Chaos Prison (dke:cpn/a24; corta el que este en curso) / ejecutor: jugador / forzar: este comando
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1},limit=1] run return run tellraw @s {"text":"[DKE] El dragon tiene que estar en Chaos Prison (dke.phase=1)","color":"red"}
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:f1/atk_end
scoreboard players set $a dke.f1 24
scoreboard players set $t dke.f1 0
tellraw @a [{"text":"[Prueba] ","color":"gold"},{"text":"Dragon a24","color":"yellow"}]
