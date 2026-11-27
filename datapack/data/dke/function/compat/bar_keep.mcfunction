# Ultimate v89: barras propias (dke:phase, dke:raid) visibles solo si toca. $barm dke.compat: 0 = automatico (por defecto: ocultas hasta que empieza la pelea al disparar al shulker), 1 = siempre visibles, 2 = siempre ocultas. $bars = estado actual (1 visibles). Ejecutor: global, cada tick desde compat/phase_tick. Forzar: /function dke:bars/toggle (o bars/on, bars/off, bars/auto)
scoreboard players set $bars dke.compat 0
execute if score $barm dke.compat matches 0 unless score $p1w dke.compat matches 1 if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] run scoreboard players set $bars dke.compat 1
execute if score $barm dke.compat matches 1 run scoreboard players set $bars dke.compat 1
execute if score $bars dke.compat matches 1 run bossbar set dke:phase players @a
execute if score $bars dke.compat matches 1 run bossbar set dke:raid players @a
execute if score $bars dke.compat matches 0 run bossbar set dke:phase players
execute if score $bars dke.compat matches 0 run bossbar set dke:raid players
execute if score $bars dke.compat matches 0 run bossbar set true_ending:extra_health players
