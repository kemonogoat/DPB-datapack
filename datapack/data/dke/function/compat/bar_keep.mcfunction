# Ultimate v89: barras propias (dke:phase, dke:raid) visibles solo si toca. $barm dke.compat: 0 = automatico (por defecto: ocultas hasta que empieza la pelea al disparar al shulker), 1 = siempre visibles, 2 = siempre ocultas. $bars = estado actual (1 visibles). Ejecutor: global, cada tick desde compat/phase_tick. Forzar: /function dke:bars/toggle (o bars/on, bars/off, bars/auto)
# v116 (barras arriba sin hueco): las barras propias NUNCA sueltan a los jugadores. Antes se vaciaban fuera de la pelea y, al volver a llenarse, el cliente las ponia DEBAJO de la barra invisible del dragon vanilla (rosa transparente) => hueco arriba.
# Ahora se reparten a todos siempre (llegan al cliente al entrar al mundo, antes que la del dragon) y "ocultar" = rosa + sin nombre. La barra vanilla queda la ultima: su hueco cae debajo y no se ve.
execute store result score $barsp dke.compat run scoreboard players get $bars dke.compat
scoreboard players set $bars dke.compat 0
execute if score $barm dke.compat matches 0 unless score $p1w dke.compat matches 1 if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run scoreboard players set $bars dke.compat 1
execute if score $barm dke.compat matches 1 run scoreboard players set $bars dke.compat 1
bossbar set dke:phase players @a
bossbar set dke:raid players @a
# la barra extra de True Ending es rosa (invisible) y solo ocupaba un hueco: no se reparte nunca (su valor se sigue calculando)
bossbar set true_ending:extra_health players
execute if score $bars dke.compat matches 0 run function dke:compat/bar_hide
execute if score $bars dke.compat matches 0 run function dke:compat/raid_bar_hide
# al pasar de oculto a visible se aplica ya el nombre/color (sin esperar al siguiente segundo)
execute if score $bars dke.compat matches 1 unless score $barsp dke.compat matches 1 run function dke:compat/bar_reveal
