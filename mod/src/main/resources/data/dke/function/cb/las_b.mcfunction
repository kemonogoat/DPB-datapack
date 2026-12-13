# linea de redstone GRANDE hacia el dragon
particle minecraft:dust{color:[1.0,0.0,0.0],scale:3.0} ~ ~ ~ 0.25 0.25 0.25 0 6 force @a[distance=..128]
particle minecraft:electric_spark ~ ~ ~ 0.3 0.3 0.3 0 1 force @a[distance=..128]
scoreboard players add $n dke.cb 1
execute positioned ^ ^ ^0.5 unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,distance=..3,limit=1] if score $n dke.cb matches ..260 run function dke:cb/las_b
