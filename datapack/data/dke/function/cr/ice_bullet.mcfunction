# Ultimate v221: destello y chispas del mod; ejecutor: breeze/Chimera / forzar: Crystal Raid o Chimera
# una bala de la rafaga de hielo: sonido, particulas y rayo desde la vara (sin quitarla)
scoreboard players set $cv dke.cr 1
playsound dke:cr.ice_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:dv/c {c:"flash ~ ~ ~ 8fd8ff 3 6"}
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:dv/c {c:"sparks ~ ~ ~ dff4ff 12 0.3 12"}
scoreboard players set $n dke.cr 0
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:cr/ray
