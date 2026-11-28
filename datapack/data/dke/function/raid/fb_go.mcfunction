# Ultimate v157: se golpeo el shulker del descanso: desaparece con efecto y la siguiente oleada empieza ya ($rt 1 -> raid/next en el tick siguiente) / ejecutor: cualquiera / forzar: function dke:raid/fb_go
execute unless score $rt dke.raid matches -2 run return 0
execute as @e[type=minecraft:shulker,tag=dke.rfb] at @s run particle minecraft:explosion ~ ~0.5 ~ 0.2 0.2 0.2 0 3 force @a[distance=..160]
execute as @e[type=minecraft:shulker,tag=dke.rfb] at @s run particle minecraft:end_rod ~ ~0.5 ~ 0 0 0 0.3 40 force @a[distance=..160]
execute as @e[type=minecraft:shulker,tag=dke.rfb] at @s run playsound minecraft:entity.shulker.death hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8 0.2
execute as @e[type=minecraft:shulker,tag=dke.rfb] at @s run playsound minecraft:event.raid.horn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1.4 0.2
function dke:raid/fb_kill
scoreboard players set $rt dke.raid 1
