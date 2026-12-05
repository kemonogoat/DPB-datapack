# Ultimate v206: carga magica del volcan con fisica de parabola (como las minas de FURIOUS BLAST): avanza con su velocidad (dke.fmvx/fmvz por tick, centesimas), sube con dke.fmvy que baja 0.06 por tick hasta caer a 1.2/tick; explota al tocar un bloque o un jugador (fdr/mc_boom; maximo 140 ticks) / ejecutor: item_display dke.fdr.mc (compat/phase_tick) / forzar: /function dke:force/furious_drill
scoreboard players add @s dke.sdi 1
execute if score @s dke.sdi matches 1 run function dke:fdr/mc_aim
particle minecraft:soul_fire_flame ~ ~ ~ 0.3 0.3 0.3 0.02 3 force @a[distance=..160]
particle minecraft:dust{color:[0.6,0.1,0.9],scale:2.0} ~ ~ ~ 0.2 0.2 0.2 0 2 force @a[distance=..160]
particle minecraft:large_smoke ~ ~ ~ 0.2 0.2 0.2 0.01 1 force @a[distance=..160]
scoreboard players operation @s dke.fmx += @s dke.fmvx
scoreboard players operation @s dke.fmy += @s dke.fmvy
scoreboard players operation @s dke.fmz += @s dke.fmvz
scoreboard players remove @s dke.fmvy 6
execute if score @s dke.fmvy matches ..-121 run scoreboard players set @s dke.fmvy -120
execute store result entity @s Pos[0] double 0.01 run scoreboard players get @s dke.fmx
execute store result entity @s Pos[1] double 0.01 run scoreboard players get @s dke.fmy
execute store result entity @s Pos[2] double 0.01 run scoreboard players get @s dke.fmz
execute if score @s dke.sdi matches 3.. at @s unless block ~ ~ ~ #minecraft:air run return run function dke:fdr/mc_boom
execute if score @s dke.sdi matches 3.. at @s if entity @a[gamemode=!spectator,distance=..2.2,limit=1] run return run function dke:fdr/mc_boom
execute if score @s dke.sdi matches 140.. at @s run return run function dke:fdr/mc_boom
execute if entity @s[y=-200,dy=136] run kill @s
