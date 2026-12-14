# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: los 3 discos salen hacia su eje dke.fdk.ax1..3 ($ph 2) / ejecutor: global / forzar: /function dke:force/furious_disk
scoreboard players set $ar1 dke.fdk 0
scoreboard players set $ar2 dke.fdk 0
scoreboard players set $ar3 dke.fdk 0
scoreboard players set $ph dke.fdk 2
scoreboard players set $ln dke.fdk 0
scoreboard players set $t dke.fdk 0
tag @a remove dke.fdk.hit
execute at @e[type=minecraft:marker,tag=dke.fdk.c] run playsound minecraft:item.trident.riptide_3 hostile @a[distance=..96] ~ ~ ~ 3 0.6
execute at @e[type=minecraft:marker,tag=dke.fdk.c] run playsound minecraft:entity.blaze.shoot hostile @a[distance=..96] ~ ~ ~ 2 0.5
