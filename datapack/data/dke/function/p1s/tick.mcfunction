# global, cada tick (desde compat/phase_tick). Etapas ($p1s): 1 = 4 cristales | 2 = sonido del warden | 3 = estrella del Nether | despues Chaos Prison
# Ultimate v155: etapa 4 = portal y bajada del dragon (s4); las perlas (dke.rpe) vuelan en las etapas 2-4 / ejecutor: servidor / forzar: automatico
execute unless score $p1s dke.compat matches 1..4 run return 0
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run return run function dke:p1s/reset
execute if score $p1w dke.compat matches 1 run return run function dke:p1s/gate_tick
execute if score $p1s dke.compat matches 1 run function dke:p1s/s1
execute if score $p1s dke.compat matches 2 run function dke:p1s/s2
execute if score $p1s dke.compat matches 3 run function dke:p1s/s3

execute if score $p1s dke.compat matches 4 run function dke:p1s/s4
execute as @e[type=minecraft:item_display,tag=dke.rpe] run function dke:p1s/pl_tick
