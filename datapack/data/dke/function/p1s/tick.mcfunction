# Ultimate v189: global, cada tick (desde compat/phase_tick). Etapas ($p1s): 1 = 4 cristales | 2 = ojo esperando el golpe | 3 = intro de Chaos Prison (figura, llaves, trims, orbita). Sin etapa 4: el gateway va en gw_tick / ejecutor: servidor / forzar: automatico
# Ultimate v160: etapas 2 (s2, ojo) y 3 (s3, animacion) rehechas; sin perlas / ejecutor: servidor / forzar: automatico
execute unless score $p1s dke.compat matches 1..3 run return 0
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run return run function dke:p1s/reset
# DPB mod 1.0.4: sin ojo de inicio (p1s/gate_* borrados): la pelea empieza siempre con las perlas y la raid / forzar: function dke:force/summon_pearls
execute if score $p1s dke.compat matches 1 run function dke:p1s/s1
execute if score $p1s dke.compat matches 2 run function dke:p1s/s2
# Ultimate v179: en la etapa 2 (ojo esperando) las reliquias de la raid siguen flotando / ejecutor: servidor / forzar: automatico
execute if score $p1s dke.compat matches 2 as @e[type=minecraft:item_display,tag=dke.rbr,tag=!dke.p1orb] at @s run function dke:raid/bs_rtick
execute if score $p1s dke.compat matches 3 run function dke:p1s/s3
