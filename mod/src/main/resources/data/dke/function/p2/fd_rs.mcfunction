# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# cada tick mientras $fdrs >= 1 (desde compat/phase_tick): si la explosion bajo la vida del dragon, se le devuelve la guardada
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] store result score $fdc dke.sq run dpbhook dget health 10
execute if score $fdc dke.sq < $fdhp dke.sq as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] store result entity @s Health float 0.1 run scoreboard players get $fdhp dke.sq
scoreboard players remove $fdrs dke.sq 1
