# Ultimate v179: etapa 4: gateway en el medio. 1-20 se abre el anillo; 20 el dragon sale del gateway en su sitio y empieza la Chaos Prison (dsc_end; sin bajada) / ejecutor: servidor (p1s/tick) / forzar: function dke:p1s/to_s4
scoreboard players add $p1i dke.p1s 1
scoreboard players set #r dke.p1s 20
scoreboard players operation #r dke.p1s < $p1i dke.p1s
scoreboard players operation #r dke.p1s *= $30 dke.p1s
execute store result storage dke:p1s gw.r double 0.01 run scoreboard players get #r dke.p1s
execute as @e[type=minecraft:marker,tag=dke.p1gw] at @s run tp @s ~ ~ ~ ~7 0
execute as @e[type=minecraft:marker,tag=dke.p1gw] at @s run function dke:p1s/gw_fx with storage dke:p1s gw
execute if score $p1i dke.p1s matches 1 as @e[type=minecraft:marker,tag=dke.p1gw] at @s run function dke:p1s/gw_open
execute if score $p1i dke.p1s matches 20.. run function dke:p1s/dsc_end
