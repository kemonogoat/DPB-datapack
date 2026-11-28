# Ultimate v155: etapa 4: portal morado que llama a la Chaos Prison. 1-20 se abre el anillo; 20 el dragon sale del portal (tag dke.p1dsc: phase_pin no lo esconde); 21-80 baja 28 bloques hasta el punto del dragon; 80 chaos_begin (con su intro) y el portal se cierra / ejecutor: servidor (p1s/tick) / forzar: function dke:p1s/to_s4
scoreboard players add $p1i dke.p1s 1
scoreboard players set #r dke.p1s 20
scoreboard players operation #r dke.p1s < $p1i dke.p1s
scoreboard players operation #r dke.p1s *= $30 dke.p1s
execute store result storage dke:p1s gw.r double 0.01 run scoreboard players get #r dke.p1s
execute as @e[type=minecraft:marker,tag=dke.p1gw] at @s run tp @s ~ ~ ~ ~7 0
execute as @e[type=minecraft:marker,tag=dke.p1gw] at @s run function dke:p1s/gw_fx with storage dke:p1s gw
execute if score $p1i dke.p1s matches 1 as @e[type=minecraft:marker,tag=dke.p1gw] at @s run function dke:p1s/gw_open
execute if score $p1i dke.p1s matches 20 as @e[type=minecraft:ender_dragon,tag=dke.p1pre,limit=1] run function dke:p1s/dsc_start
execute if score $p1i dke.p1s matches 21..79 as @e[type=minecraft:ender_dragon,tag=dke.p1dsc,limit=1] at @s run tp @s ~ ~-0.47 ~
execute if score $p1i dke.p1s matches 21..79 as @e[type=minecraft:ender_dragon,tag=dke.p1dsc,limit=1] at @s run particle minecraft:reverse_portal ~ ~2 ~ 3 2 3 0.05 25 force @a[distance=..160]
execute if score $p1i dke.p1s matches 80.. run function dke:p1s/dsc_end
