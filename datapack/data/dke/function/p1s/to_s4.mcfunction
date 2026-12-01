# Se rompe el ojo (con el fragmento y la estrella fundidos): se abre el portal y el dragon baja (s4)
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run particle minecraft:soul_fire_flame ~ ~ ~ 2 2 2 0.3 80 force @a[distance=..110]
kill @e[type=minecraft:item_display,tag=dke.p1orb]
execute as @e[type=minecraft:item_display,tag=dke.p1star] at @s run function dke:p1s/star_break
kill @e[type=minecraft:marker,tag=dke.p1gw]
# Ultimate v179: el gateway morado se abre en el medio, donde se fundieron el ojo, el fragmento y la estrella (dke.p1gw); a los 20 ticks empieza la Chaos Prison sin la bajada del dragon (etapa 4, p1s/s4) / ejecutor: servidor / forzar: function dke:p1s/to_s4
execute at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.p1s","dke.p1gw"]}
execute unless entity @e[type=minecraft:marker,tag=dke.p1gw] at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run summon minecraft:marker ~ ~2 ~ {Tags:["dke.p1s","dke.p1gw"]}
kill @e[type=minecraft:item_display,tag=dke.p1star]
kill @e[type=minecraft:marker,tag=dke.ptw]
scoreboard players set $p1s dke.compat 4
scoreboard players set $p1i dke.p1s 0
