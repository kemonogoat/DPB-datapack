# Durante la secuencia del huevo (dke.seq=1) solo se oculta la barra; todo lo demas lo gobierna seq_tick
execute if score @s dke.seq matches 1 run return run function dke:compat/bar_hide
# Coreografia por dragon real (cada tick, DESPUES de TRU.E).
function dke:compat/phase_bar
execute if score @s dke.phase matches 1 if score @s dke.shield matches 1 if score 5tick trueEnding_clock matches 1 run function dke:compat/shield_check
execute if score @s dke.phase matches 4 run function dke:compat/final_roar
