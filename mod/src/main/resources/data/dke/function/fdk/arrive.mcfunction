# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: el disco $(i) se clava en su torre ($ar$(i) 1) / ejecutor: global / forzar: /function dke:force/furious_disk
$scoreboard players set $ar$(i) dke.fdk 1
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] run playsound minecraft:item.mace.smash_ground_heavy hostile @a[distance=..96] ~ ~ ~ 3 0.7
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] run playsound minecraft:entity.breeze.wind_burst hostile @a[distance=..96] ~ ~ ~ 3 0.5
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] facing entity @e[type=minecraft:marker,tag=dke.fdk.ax$(i),limit=1] feet rotated ~ 0 positioned ^ ^ ^4.85 run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~ ~ 0.5 0.5 0.5 0.4 60 force @a[distance=..128]
