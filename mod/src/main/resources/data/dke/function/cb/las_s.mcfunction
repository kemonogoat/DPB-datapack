# ejecutor: Chimera, mirando al dragon (facing). Linea de redstone pequena hacia el dragon
particle minecraft:dust{color:[1.0,0.0,0.0],scale:1.0} ~ ~ ~ 0 0 0 0 2 force @a[distance=..128]
scoreboard players add $n dke.cb 1
execute positioned ^ ^ ^0.5 unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,distance=..3,limit=1] if score $n dke.cb matches ..260 run function dke:cb/las_s
