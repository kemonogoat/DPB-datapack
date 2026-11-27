particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.5} ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
scoreboard players add $n dke.fi 1
execute if score $n dke.fi matches 31.. run scoreboard players set $n dke.fi 0
execute if score $n dke.fi matches 1..30 positioned ~0 ~0 ~1 run function dke:fi/ez
execute if score $n dke.fi matches 0 run return 0
