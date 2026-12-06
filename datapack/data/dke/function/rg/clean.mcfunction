# Ultimate v210: REGENERACION DEL TERRENO: LIMPIEZA: regenera ya las zonas pendientes, quita marcadores/etiquetas y borra la copia ($job 2); al acabar quita la carga forzada / ejecutor: servidor (ender_dragon_death, p1s/begin, uninstall) / forzar: /function dke:rg/clean
execute if score $bk dke.rg matches 1 as @e[type=minecraft:marker,tag=dke.rgr] at @s run function dke:rg/restore
kill @e[type=minecraft:marker,tag=dke.rgr]
kill @e[type=minecraft:marker,tag=dke.rgc]
tag @e[type=minecraft:end_crystal,tag=dke.rgk] remove dke.rgk
execute if score $bk dke.rg matches 1 run scoreboard players set $job dke.rg 2
execute if score $job dke.rg matches 1 run scoreboard players set $job dke.rg 2
scoreboard players set $bk dke.rg 0
scoreboard players set $cell dke.rg 0
