# Ultimate v220: vuelo del magma (gravedad 6, tope -120); al tocar un bloque solido cae (cbf/m_land) / ejecutor: block_display dke.cbf.m / forzar: /function dke:force/chimera_fire
scoreboard players add @s dke.cbf 1
scoreboard players operation @s dke.fmx += @s dke.fmvx
scoreboard players operation @s dke.fmy += @s dke.fmvy
scoreboard players operation @s dke.fmz += @s dke.fmvz
scoreboard players remove @s dke.fmvy 6
execute if score @s dke.fmvy matches ..-121 run scoreboard players set @s dke.fmvy -120
execute store result entity @s Pos[0] double 0.01 run scoreboard players get @s dke.fmx
execute store result entity @s Pos[1] double 0.01 run scoreboard players get @s dke.fmy
execute store result entity @s Pos[2] double 0.01 run scoreboard players get @s dke.fmz
execute if score @s dke.cbf matches 3.. at @s unless block ~ ~ ~ #dke:osl_soft run return run function dke:cbf/m_land
execute if score @s dke.cbf matches 200.. run return run kill @s
execute if entity @s[y=-200,dy=136] run kill @s
