# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: prepara el disco $(i): punto de bajada en el suelo bajo su centro (si es vacio, a 8 bloques del jugador mas cercano, girado $(r)) y crea el disco / ejecutor: global (fdk/start) / forzar: /function dke:force/furious_disk
$execute as @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] at @s positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~1 ~ {Tags:["dke.fdk.ds","dke.fdk.ds$(i)"]}
$execute as @e[type=minecraft:marker,tag=dke.fdk.ds$(i),limit=1] at @s if entity @s[y=-200,dy=190] at @p[gamemode=!spectator] rotated $(r) 0 positioned ^ ^ ^8 positioned over motion_blocking_no_leaves run tp @s ~ ~1 ~
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] run function dke:fdk/mk_disc {i:$(i)}
