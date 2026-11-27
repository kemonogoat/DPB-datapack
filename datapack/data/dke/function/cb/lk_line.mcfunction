execute if score $lkv dke.cb matches 1 run particle minecraft:dust{color:[1.0,0.45,0.1],scale:0.7} ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $lkv dke.cb matches 2 run particle minecraft:dust{color:[0.55,0.85,1.0],scale:0.7} ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
scoreboard players add $lkn dke.cb 1
execute if score $lkn dke.cb matches ..60 positioned ^ ^ ^2 run function dke:cb/lk_line
