# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# Llamada cada tick desde dke:p2/tick. Interruptor: $p2vrt dke.compat (1 = activo). Cooldown de 1 s ($cd) entre ataques, sin probabilidad.
execute unless score $cd dke.vrt matches 0.. run scoreboard players set $cd dke.vrt 0
execute if score $cd dke.vrt matches 1.. run scoreboard players remove $cd dke.vrt 1
execute if score $act dke.vrt matches 1 run function dke:vrt/run
# Ultimate v123: MODO TEST: no se lanza solo (los force/* siguen). Activar: /function dke:test/on
execute unless score $test dke.compat matches 1 if score $p2vrt dke.compat matches 1 if score $alvrt dke.sq matches 1 unless score $seq dke.compat matches 1 unless score $act dke.ds matches 1 unless score $act dke.ebl matches 1 unless score $act dke.gs matches 1 if score $act dke.vrt matches 0 if score $cd dke.vrt matches 0 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3..4,dke.seq=0,trueEnding_bosstime=219..220},limit=1] at @s run function dke:vrt/pick
execute as @a[scores={dke.vrt=1..}] run scoreboard players remove @s dke.vrt 1
# v89: ojos del laser (autonomos)
execute as @e[type=minecraft:item_display,tag=dke.vrt.eye] at @s run function dke:vrt/eye_tick
# v92: los beacons de la fase 1 (bm_p de VIRTUE-V) se mueven tambien con el dragon de fase 2 (en la fase 1 los mueve f1/run); dke.hzx = espera de 1 s entre explosiones por jugador
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] as @e[type=minecraft:item_display,tag=dke.f1bm] at @s run function dke:f1/bm_tick
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run scoreboard players remove @a[scores={dke.hzx=1..}] dke.hzx 1
# v95: beacon lanzado de VIRTUE-V, independiente de f1/bm_tick
execute as @e[type=minecraft:item_display,tag=dke.vrv.mv] at @s run function dke:vrt/mv_tick
execute unless entity @e[type=minecraft:ender_dragon,limit=1] run kill @e[type=minecraft:item_display,tag=dke.vrv.mv]
