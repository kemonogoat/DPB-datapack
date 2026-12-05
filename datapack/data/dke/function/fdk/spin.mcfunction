# Ultimate v207: gira el disco $(i) en su centro y dibuja el borde / ejecutor: global (fdk/tick) / forzar: /function dke:force/furious_disk
$execute as @e[type=minecraft:block_display,tag=dke.fdk.d$(i)] at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] rotated as @s run tp @s ~ ~ ~ ~20 0
$execute as @e[type=minecraft:block_display,tag=dke.fdk.d$(i),tag=dke.fdk.s0,limit=1] at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] rotated as @s run function dke:fdk/rim
$execute as @e[type=minecraft:block_display,tag=dke.fdk.d$(i),tag=dke.fdk.s1,limit=1] at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] rotated as @s run function dke:fdk/rim
