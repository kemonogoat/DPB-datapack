# Ultimate v227: $n dke.cr a 0 antes de cr/ray (el rayo se calcula y dibuja al final con cr/ray_end) / ejecutor: igual que antes / forzar: igual que antes
# ejecutor: Chimera/clon. Un disparo de fuego (rayo instantaneo) a la posicion BLOQUEADA 15 ticks antes (linea de aviso: hay que moverse), igual que el blaze de fuego
function dke:cr/sh_new
execute if entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] run function dke:cb/lk_aim
execute unless entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] run function dke:cr/sh_track
playsound dke:cr.fire_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
particle minecraft:flash ~ ~1.2 ~ 0 0 0 0 1 force @a[distance=..64]
scoreboard players set $n dke.cr 0
scoreboard players set $cv dke.cr 0
scoreboard players set $n dke.cr 0
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:cr/ray
kill @e[type=minecraft:item_display,tag=dke.cr.h,distance=..4]
kill @e[type=minecraft:marker,tag=dke.cb.lk]
