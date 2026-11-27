# v51: intro del dragon de la fase 1 (dura lo que la pista HATE intro: 206 ticks). dke.intro: 0..205 cayendo, 206 rayos, 210 fin (el ciclo de ataques de f1/run espera a que llegue a 210)
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,scores={dke.phase=1}] unless score @s dke.intro matches 0.. run scoreboard players set @s dke.intro 210
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,scores={dke.phase=1,dke.intro=0..209}] at @s run function dke:compat/intro_step
