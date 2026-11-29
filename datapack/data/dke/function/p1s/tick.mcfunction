# global, cada tick (desde compat/phase_tick). Etapas ($p1s): 1 = 4 cristales | 2 = ojo esperando el golpe | 3 = warden, wither y espiral | 4 = gateway y bajada del dragon | despues Chaos Prison
# Ultimate v160: etapas 2 (s2, ojo) y 3 (s3, animacion) rehechas; sin perlas / ejecutor: servidor / forzar: automatico
execute unless score $p1s dke.compat matches 1..4 run return 0
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run return run function dke:p1s/reset
execute if score $p1w dke.compat matches 1 run return run function dke:p1s/gate_tick
execute if score $p1s dke.compat matches 1 run function dke:p1s/s1
execute if score $p1s dke.compat matches 2 run function dke:p1s/s2
execute if score $p1s dke.compat matches 3 run function dke:p1s/s3
execute if score $p1s dke.compat matches 4 run function dke:p1s/s4
