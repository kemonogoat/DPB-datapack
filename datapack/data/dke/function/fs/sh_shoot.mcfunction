# Ultimate v227: $n dke.cr a 0 antes de cr/ray (el rayo se calcula y dibuja al final con cr/ray_end) / ejecutor: igual que antes / forzar: igual que antes
# disparo instantaneo (mismo rayo de fuego que los blaze de Crystal Raid, cr/ray: 20 de dano player_attack + ceguera + veneno). La vara desaparece
scoreboard players set $cv dke.cr 0
playsound dke:cr.fire_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..64]
execute as @n[type=minecraft:item_display,tag=dke.fs.h,distance=..4] at @s run particle minecraft:flame ~ ~ ~ 0.15 0.15 0.15 0.05 20 force @a[distance=..64]
scoreboard players set $n dke.cr 0
scoreboard players set $n dke.cr 0
execute as @n[type=minecraft:item_display,tag=dke.fs.h,distance=..4] at @s run function dke:cr/ray
# Ultimate v119: estela del disparo. Forzar: /function dke:force/furious_shot
execute as @n[type=minecraft:item_display,tag=dke.fs.h,distance=..4] at @s run function dke:fs/shot_fx
kill @e[type=minecraft:item_display,tag=dke.fs.h,distance=..4]
