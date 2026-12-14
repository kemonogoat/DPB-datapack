# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# apunta la amatista (0,9 bloques delante del shulker) al centro del cuerpo del jugador objetivo
scoreboard players operation $t dke.cr = @s dke.crp
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s run function dke:cr/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
execute at @s facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run tp @s ~ ~ ~ ~ ~
execute at @s positioned ~ ~1.2 ~ facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] run tp @s ^ ^ ^0.9 ~ ~
kill @e[type=minecraft:marker,tag=dke.cr.t]
