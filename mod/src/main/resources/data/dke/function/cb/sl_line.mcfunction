particle minecraft:dust{color:[0.55,0.85,1.0],scale:1.1} ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
scoreboard players add $sn dke.cb 1
execute if score $sn dke.cb matches ..100 unless entity @n[type=minecraft:marker,tag=dke.cb.sln,distance=..1.2] positioned ^ ^ ^1 run function dke:cb/sl_line
