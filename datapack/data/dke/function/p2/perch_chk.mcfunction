# Ultimate v110: $prc dke.sq = 1 si el dragon real de Prime va a posarse o esta posado (DragonPhase 2..3 o 5..7) sin ataque en curso. Bloquea ataques nuevos (p2/sched) y el dodge (dg/tick). Ejecutor: global. Forzar: esperar a que el dragon se pose
scoreboard players set $prc dke.sq 0
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3,trueEnding_dragonphase=2..3},limit=1] run scoreboard players set $prc dke.sq 1
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3,trueEnding_dragonphase=5..7},limit=1] run scoreboard players set $prc dke.sq 1
