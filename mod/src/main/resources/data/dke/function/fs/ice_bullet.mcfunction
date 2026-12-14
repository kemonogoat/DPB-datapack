# DPB mod 1.0.69: parte de FURIOUS SHOT (Prime)
# Ultimate v227: $n dke.cr a 0 antes de cr/ray (el rayo se calcula y dibuja al final con cr/ray_end) / ejecutor: igual que antes / forzar: igual que antes
# una bala de hielo de FURIOUS SHOT (mismo rayo que el breeze de Crystal Raid, $cv=1: 4 de dano + hambre III 2 s), desde la vara sin quitarla
scoreboard players set $cv dke.cr 1
playsound dke:cr.ice_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
scoreboard players set $n dke.cr 0
scoreboard players set $n dke.cr 0
execute as @n[type=minecraft:item_display,tag=dke.fs.h,distance=..4] at @s run function dke:cr/ray
# Ultimate v119: estela del disparo de hielo. Forzar: /function dke:force/furious_shot
