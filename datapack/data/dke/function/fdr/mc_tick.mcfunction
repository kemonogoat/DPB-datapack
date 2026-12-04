# Ultimate v200: carga magica del volcan: sube 12 ticks, apunta a un jugador (fdr/mc_aim) y vuela recta hasta chocar (fdr/mc_boom; maximo 90 ticks) / ejecutor: item_display dke.fdr.mc (compat/phase_tick) / forzar: /function dke:force/furious_drill
scoreboard players add @s dke.sdi 1
particle minecraft:soul_fire_flame ~ ~ ~ 0.3 0.3 0.3 0.02 3 force @a[distance=..160]
particle minecraft:dust{color:[0.6,0.1,0.9],scale:2.0} ~ ~ ~ 0.2 0.2 0.2 0 2 force @a[distance=..160]
particle minecraft:large_smoke ~ ~ ~ 0.2 0.2 0.2 0.01 1 force @a[distance=..160]
execute if score @s dke.sdi matches ..12 run return run tp @s ~ ~0.9 ~
execute if score @s dke.sdi matches 13 run function dke:fdr/mc_aim
execute if entity @a[gamemode=!spectator,distance=..2.2,limit=1] run return run function dke:fdr/mc_boom
execute unless block ^ ^ ^1.3 #minecraft:air run return run function dke:fdr/mc_boom
execute if score @s dke.sdi matches 90.. run return run function dke:fdr/mc_boom
tp @s ^ ^ ^1.3
