# v182: cubo de end_rod que cubre al dragon durante la Chaos Prison (global, cada tick desde compat/phase_tick). Se quita al liberarse el dragon (p1s/free)
execute unless entity @e[type=minecraft:marker,tag=dke.p1cube,limit=1] run return 0
# v275: el cubo solo existe en la fase 1 (Chaos Prison); en cualquier otra fase (Ender Prime, etc.) se elimina siempre (antes se quedaba si el dragon pasaba de fase sin liberarse: force, saltos, recargas)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,scores={dke.phase=1},limit=1] run return run kill @e[type=minecraft:marker,tag=dke.p1cube]
# sigue al dragon (centro del cubo 3 bloques sobre su posicion) y gira 0,5 grados/tick; DPB 1.0: la jaula la dibuja el mod (dpbvfx cage), se refresca cada segundo
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] at @s run tp @e[type=minecraft:marker,tag=dke.p1cube,limit=1] ~ ~3 ~
execute as @e[type=minecraft:marker,tag=dke.p1cube] at @s run tp @s ~ ~ ~ ~0.5 ~
execute if score 20tick trueEnding_clock matches 1 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,scores={dke.phase=1},limit=1] run dpbvfx cage @s 10 3 0.5 b04cff 30
