# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# DPB mod 1.0.16: sin fdk/rim (el fuego del borde lo dibuja el mod) / ejecutor: igual que antes / forzar: /function dke:force/furious_disk
# Ultimate v207: gira el disco $(i) en su centro y dibuja el borde / ejecutor: global (fdk/tick) / forzar: /function dke:force/furious_disk
$execute as @e[type=minecraft:block_display,tag=dke.fdk.d$(i)] at @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] rotated as @s run tp @s ~ ~ ~ ~20 0
