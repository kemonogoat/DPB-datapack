# Global, cada tick (desde phase_tick). Secuencia del huevo / dialogo de fin de fase 1.
execute unless score $seq dke.compat matches 1 run return 0
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.seqd,limit=1] run return run function dke:compat/seq_abort
execute as @e[type=minecraft:ender_dragon,tag=dke.seqd,limit=1] run function dke:compat/seq_dragon_hold
execute if score $seqst dke.compat matches 0 run scoreboard players add $sqf dke.compat 1
execute if score $seqst dke.compat matches 0 if score $sqf dke.compat matches 3000.. run return run function dke:compat/seq_end
execute if score $seqst dke.compat matches 1 run function dke:compat/seq_run
