# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# DPB mod 1.0.16: estela de fuego del mod / ejecutor: igual que antes / forzar: /function dke:force/furious_disk
# Ultimate v207: vuelo del bloque de magma: parabola (gravedad 6 centesimas/tick, tope -120); al entrar en un bloque solido (no #dke:osl_soft) hace el agujero de lava (fdk/m_land) / ejecutor: block_display dke.fdk.m (compat/phase_tick) / forzar: /function dke:force/furious_disk
scoreboard players add @s dke.fdk 1
scoreboard players operation @s dke.fmx += @s dke.fmvx
scoreboard players operation @s dke.fmy += @s dke.fmvy
scoreboard players operation @s dke.fmz += @s dke.fmvz
scoreboard players remove @s dke.fmvy 6
execute if score @s dke.fmvy matches ..-121 run scoreboard players set @s dke.fmvy -120
execute store result entity @s Pos[0] double 0.01 run scoreboard players get @s dke.fmx
execute store result entity @s Pos[1] double 0.01 run scoreboard players get @s dke.fmy
execute store result entity @s Pos[2] double 0.01 run scoreboard players get @s dke.fmz
execute at @s run dpbvfx fx flame ~ ~ ~ ~ ~ ~ ff6a1a 0.9 16
execute if score @s dke.fdk matches 3.. at @s unless block ~ ~ ~ #dke:osl_soft run return run function dke:fdk/m_land
execute if score @s dke.fdk matches 200.. run return run kill @s
execute if entity @s[y=-200,dy=136] run kill @s
