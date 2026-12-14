# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# DPB mod 1.0.16: sin llamas vanilla: el fuego del borde lo dibuja el mod (SPIN, disco) / ejecutor: igual que antes / forzar: /function dke:force/furious_disk
# Ultimate v207: disco $(i): 3 pasos de 0.18 (10.8 b/s) o 6 entre torres (21.6 b/s, $n >= 1); dano 40 (fdk/hit) a quien toque / ejecutor: global (fdk/p_mv) / forzar: /function dke:force/furious_disk
$execute if score $ar$(i) dke.fdk matches 1 run return 0
$execute as @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] at @s run function dke:fdk/mv {i:$(i)}
$execute as @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] at @s run function dke:fdk/mv {i:$(i)}
$execute as @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] at @s run function dke:fdk/mv {i:$(i)}
$execute if score $n dke.fdk matches 1.. as @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] at @s run function dke:fdk/mv {i:$(i)}
$execute if score $n dke.fdk matches 1.. as @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] at @s run function dke:fdk/mv {i:$(i)}
$execute if score $n dke.fdk matches 1.. as @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] at @s run function dke:fdk/mv {i:$(i)}
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] positioned ~-4.85 ~-1.5 ~-4.85 as @a[gamemode=!spectator,dx=9.7,dy=2.5,dz=9.7,tag=!dke.fdk.hit] at @s if entity @e[type=minecraft:marker,tag=dke.fdk.c$(i),distance=..6.4] run function dke:fdk/hit
$execute at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~-0.5 ~ 2 0 2 0.2 5 force @a[distance=..96]
