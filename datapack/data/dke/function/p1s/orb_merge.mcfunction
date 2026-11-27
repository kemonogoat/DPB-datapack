# v233: 2 ticks antes de romperse la galaxia, fragmento y estrella se juntan con ella (viajan en 2 ticks)
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run data modify entity @s teleport_duration set value 2
execute at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] as @e[type=minecraft:item_display,tag=dke.p1orb] run tp @s ~ ~ ~
