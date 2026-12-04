# Fase 2 (dke.phase=3, fuera del dialogo): una frase en orden cada 60 s (1200 ticks; la primera a los 60 s de empezar la fase). $tk -1 = sin armar.
execute unless score $p2talk dke.compat matches 1 run return run scoreboard players set $tk dke.compat -1
execute store success score $tp3 dke.compat if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3,dke.seq=0}]
execute if score $tp3 dke.compat matches 0 run return run scoreboard players set $tk dke.compat -1
execute if score $tk dke.compat matches -1 run return run scoreboard players set $tk dke.compat 1200
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
scoreboard players remove $tk dke.compat 1
execute if score $tk dke.compat matches ..0 if score $tn dke.compat matches ..11 run function dke:compat/talk_say
execute if score $tk dke.compat matches ..0 run scoreboard players set $tk dke.compat 1200
