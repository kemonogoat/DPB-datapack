# v362: lista completa: nueva lista, sin pausa extra (el cooldown lo decide sched: 4 s)
function dke:p2/sq_clear_used
# v38: FURIOUS HYPERCHARGE cierra las listas 1, 3, 5... (una de cada dos). $hcpar: 0 = esta lista termina con hypercharge, 1 = la siguiente no
execute if score $hcpar dke.hc matches 1 run scoreboard players set $hcpar dke.hc 2
# Ultimate v123: MODO TEST: no se lanza solo (los force/* siguen). Activar: /function dke:test/on
execute unless score $test dke.compat matches 1 if score $hcpar dke.hc matches 0 if score $p2hc dke.compat matches 1 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] at @s run function dke:hc/start
execute if score $hcpar dke.hc matches 0 run scoreboard players set $hcpar dke.hc 1
execute if score $hcpar dke.hc matches 2 run scoreboard players set $hcpar dke.hc 0
