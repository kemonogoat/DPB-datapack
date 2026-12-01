# Ultimate v179: las reliquias caen del cielo (59 ticks, teleport_duration) hasta el inicio de la espiral: 30 bloques del ojo (fragmento al este, estrella al oeste), 2 por encima / ejecutor: servidor (s3 tick 1) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run data modify entity @s teleport_duration set value 59
execute as @e[type=minecraft:item_display,tag=dke.p1sh] at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] run tp @s ~30 ~2 ~
execute as @e[type=minecraft:item_display,tag=dke.p1ns] at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] run tp @s ~-30 ~2 ~
execute as @e[type=minecraft:item_display,tag=dke.p1orb] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..200]
execute as @e[type=minecraft:item_display,tag=dke.p1orb] at @s run playsound minecraft:entity.allay.item_thrown hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5 0.3
