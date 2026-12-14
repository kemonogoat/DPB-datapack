# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# v320: espera a que acabe el triple dive y entonces ruge y lanza el SUPER DIVE (sdv/start). $tsd dke.sq: 0 = inactivo, n>=1 = ticks desde el inicio.
execute unless score $tsd dke.sq matches 1.. run return 0
scoreboard players add $tsd dke.sq 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return run scoreboard players set $tsd dke.sq 0
execute if score $tsd dke.sq matches 1500.. run return run scoreboard players set $tsd dke.sq 0
execute if score $tsd dke.sq matches ..12 run return 0
execute if entity @e[type=minecraft:ender_dragon,tag=trueEnding_inattack_doubledive,limit=1] run return 0
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={trueEnding_bosstime=900..1999},limit=1] run return 0
scoreboard players set $tsd dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] at @s run function dke:p2/dsd_roar
