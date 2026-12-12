# el dragon vuelve a su posicion y retoma la batalla
scoreboard players set $dhid dke.cb 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run function dke:cb/dr_show_do
