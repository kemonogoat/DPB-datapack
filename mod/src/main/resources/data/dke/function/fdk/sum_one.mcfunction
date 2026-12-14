# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: baja el disco $(i) 0.8/tick hacia dke.fdk.ds$(i); al llegar se posa y borra el punto / ejecutor: global (fdk/p_sum) / forzar: /function dke:force/furious_disk
$execute unless entity @e[type=minecraft:marker,tag=dke.fdk.ds$(i),limit=1] run return 0
$execute as @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] at @s unless entity @e[type=minecraft:marker,tag=dke.fdk.ds$(i),distance=..0.8,limit=1] facing entity @e[type=minecraft:marker,tag=dke.fdk.ds$(i),limit=1] feet run return run tp @s ^ ^ ^0.8
$execute as @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] run tp @s @e[type=minecraft:marker,tag=dke.fdk.ds$(i),limit=1]
$kill @e[type=minecraft:marker,tag=dke.fdk.ds$(i)]
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] run playsound minecraft:item.mace.smash_ground_heavy hostile @a[distance=..96] ~ ~ ~ 2 0.7
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~-0.5 ~ 2.5 0.2 2.5 0.3 50 force @a[distance=..128]
