# Se rompe la estrella: el dragon aparece donde cayo y empieza la Chaos Prison
execute as @e[type=minecraft:item_display,tag=dke.p1star] at @s run particle minecraft:soul_fire_flame ~ ~ ~ 2 2 2 0.3 80 force @a[distance=..110]
kill @e[type=minecraft:item_display,tag=dke.p1orb]
execute as @e[type=minecraft:item_display,tag=dke.p1star] at @s run function dke:p1s/star_break
kill @e[type=minecraft:item_display,tag=dke.p1star]
execute at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run tp @e[type=minecraft:ender_dragon,tag=dke.p1pre,limit=1] ~ ~ ~
execute as @e[type=minecraft:ender_dragon,tag=dke.p1pre,limit=1] at @s run function dke:p1s/chaos_begin
kill @e[type=minecraft:marker,tag=dke.p1tgt]
