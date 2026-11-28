# global, cada tick (desde compat/phase_tick). Etapas ($p1s): 1 = 4 cristales | 2 = sonido del warden | 3 = estrella del Nether | despues Chaos Prison
execute unless score $p1s dke.compat matches 1..3 run return 0
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run return run function dke:p1s/reset
execute if score $p1w dke.compat matches 1 run return run function dke:p1s/gate_tick
execute if score $p1s dke.compat matches 1 run function dke:p1s/s1
execute if score $p1s dke.compat matches 2 run function dke:p1s/s2
execute if score $p1s dke.compat matches 3 run function dke:p1s/s3
