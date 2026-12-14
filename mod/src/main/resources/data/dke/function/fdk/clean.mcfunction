# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: limpia FURIOUS DISK (discos, centros y marcadores; los bloques de magma y agujeros de lava siguen solos) / ejecutor: global / forzar: /function dke:force/furious_disk
kill @e[type=minecraft:block_display,tag=dke.fdk.d]
kill @e[type=minecraft:marker,tag=dke.fdk.c]
kill @e[type=minecraft:marker,tag=dke.fdk.ds]
kill @e[type=minecraft:marker,tag=dke.fdk.ax]
kill @e[type=minecraft:marker,tag=dke.fdk.nx]
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.fdk.v0
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.fdk.v1
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.fdk.v2
tag @e[type=minecraft:marker,tag=dke.fdk.lt] remove dke.fdk.lt
tag @a remove dke.fdk.hit
scoreboard players set $ph dke.fdk 0
scoreboard players set $fka dke.fdk 0
scoreboard players set $ln dke.fdk 0
