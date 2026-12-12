# Fases 1..4 del dragon. Si el dragon (que siempre lleva un totem en la mano) ya no lo tiene y esta en fase 1-3, pasa a la siguiente.
# En la fase 4 no se intercepta: el totem de TRU.E dispara su fase final como siempre.
# Los senuelos del dive (trueEnding_mirrordragon) se ignoran.
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] unless score @s dke.phase matches 0.. run scoreboard players set @s dke.phase 1
# v44: Chaos Prison (1024 HP): vida actual en dke.hp; a los 60 HP (v308, antes 40) se teletransporta al centro al instante (phase_return_start) y alli "muere" (secuencia del huevo); la via antigua (perder el totem) se mantiene como respaldo
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1}] store result score @s dke.hp run data get entity @s Health
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=trueEnding_dragon_particlechecked,scores={dke.phase=1,dke.hp=..60}] unless score @s dke.seq matches 1 unless entity @s[tag=dke.ret] at @s run function dke:compat/phase_return_start
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=trueEnding_dragon_particlechecked,scores={dke.phase=1}] unless score @s dke.seq matches 1 unless entity @s[tag=dke.ret] unless predicate true_ending:holding/totem at @s run function dke:compat/seq_start
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=trueEnding_dragon_particlechecked,scores={dke.phase=2..3}] unless score @s dke.seq matches 1 unless predicate true_ending:holding/totem at @s run function dke:compat/phase_next
# v9 Fase 1: los ataques propios de DKE exigen DragonPhase 0/1 (vuelo). Se deja en 0 durante los ticks de DKE/TRU y phase_pin lo vuelve a poner en hover (10) al final.
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1}] run data modify entity @s DragonPhase set value 0
