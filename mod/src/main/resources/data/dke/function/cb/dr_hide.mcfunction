# el dragon se queda quieto y se esconde bajo la isla durante la intro (guarda su posicion)
scoreboard players set $pause dke.cb 1
scoreboard players set $dhid dke.cb 1
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run function dke:cb/dr_hide_do
kill @e[type=minecraft:marker,tag=dke.fdarm]
kill @e[type=minecraft:item_display,tag=dke.fdb]
function dke:p2/fd_end
scoreboard players set $ufd dke.sq 0
