# Se rompe la estrella (y explotan las perlas): se abre el portal y el dragon baja (s4)
execute as @e[type=minecraft:item_display,tag=dke.p1star] at @s run particle minecraft:soul_fire_flame ~ ~ ~ 2 2 2 0.3 80 force @a[distance=..110]
kill @e[type=minecraft:item_display,tag=dke.p1orb]
execute as @e[type=minecraft:item_display,tag=dke.p1star] at @s run function dke:p1s/star_break
kill @e[type=minecraft:item_display,tag=dke.p1star]
# Ultimate v155: las perlas explotan y abren un portal morado 28 bloques sobre el centro (dke.p1gw); el dragon baja por el (etapa 4, p1s/s4) y luego empieza la Chaos Prison / ejecutor: servidor / forzar: function dke:p1s/to_s4
execute as @e[type=minecraft:item_display,tag=dke.rpe] at @s run function dke:p1s/pl_boom
kill @e[type=minecraft:marker,tag=dke.p1gw]
execute at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run summon minecraft:marker ~ ~28 ~ {Tags:["dke.p1s","dke.p1gw"]}
scoreboard players set $p1s dke.compat 4
scoreboard players set $p1i dke.p1s 0
