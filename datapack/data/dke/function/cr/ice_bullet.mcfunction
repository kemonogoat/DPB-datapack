# una bala de la rafaga de hielo: sonido, particulas y rayo desde la vara (sin quitarla)
scoreboard players set $cv dke.cr 1
playsound dke:cr.ice_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
particle minecraft:flash ~ ~1.2 ~ 0 0 0 0 1 force @a[distance=..64]
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run particle minecraft:snowflake ~ ~ ~ 0.2 0.2 0.2 0.05 25 force @a[distance=..64]
scoreboard players set $n dke.cr 0
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:cr/ray
