# DPB mod 1.0.69: parte de FURIOUS SHOT (Prime)
# ejecutor: shulker. Apunta la vara (0,9 bloques delante) al centro del cuerpo del jugador mas cercano
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @p[gamemode=!spectator,predicate=dke:dragon_lair] at @s run function dke:cr/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
execute at @s facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run tp @s ~ ~ ~ ~ ~
execute at @s positioned ~ ~0.5 ~ facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet as @n[type=minecraft:item_display,tag=dke.fs.h,distance=..4] run tp @s ^ ^ ^0.9 ~ ~
# Ultimate v119: mira laser cada 2 ticks. Forzar: /function dke:force/furious_shot
execute if score $fx dke.fs matches ..16 if score @s dke.crw matches 0.. at @s positioned ~ ~0.5 ~ facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet positioned ^ ^ ^1.5 run function dke:vfx/sight with storage dke:fs fx
kill @e[type=minecraft:marker,tag=dke.cr.t]
