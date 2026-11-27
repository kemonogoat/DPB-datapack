particle minecraft:dust{color:[0.55,0.85,1.0],scale:1.4} ~ ~ ~ 0.15 0.15 0.15 0 3 force @a[distance=..128]
scoreboard players set $L dke.cb 0
execute if block ~ ~-1 ~ minecraft:air run scoreboard players set $L dke.cb 1
execute if block ~ ~-1 ~ minecraft:cave_air run scoreboard players set $L dke.cb 1
execute if block ~ ~-1 ~ minecraft:void_air run scoreboard players set $L dke.cb 1
execute if score $L dke.cb matches 1 run return run tp @s ~ ~-1 ~
function dke:cb/sl_land
