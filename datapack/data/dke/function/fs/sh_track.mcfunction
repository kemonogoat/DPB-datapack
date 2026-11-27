# ejecutor: shulker. Apunta la vara (0,9 bloques delante) al centro del cuerpo del jugador mas cercano
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @p[gamemode=!spectator,predicate=dke:dragon_lair] at @s run function dke:cr/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
execute at @s facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run tp @s ~ ~ ~ ~ ~
execute at @s positioned ~ ~0.5 ~ facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet as @n[type=minecraft:item_display,tag=dke.fs.h,distance=..4] run tp @s ^ ^ ^0.9 ~ ~
kill @e[type=minecraft:marker,tag=dke.cr.t]
