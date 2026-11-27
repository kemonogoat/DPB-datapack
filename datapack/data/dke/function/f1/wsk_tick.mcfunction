# Ejecutor: esqueleto wither invocado. Desaparece a los 30 s (600 ticks)
scoreboard players add @s dke.f1b 1
execute if score @s dke.f1b matches 600.. run function dke:f1/wsk_end
