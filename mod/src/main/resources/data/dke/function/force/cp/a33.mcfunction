# DPB mod 1.0.41 PRUEBA: lanza YA el ataque 33 de la Chaos Prison (cpn/a33, Java PrisonAttacks; corta el que este en curso) / ejecutor: jugador / forzar: /dpb attack cp/a33
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1},limit=1] run return 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:f1/atk_end
scoreboard players set $a dke.f1 33
scoreboard players set $t dke.f1 0
