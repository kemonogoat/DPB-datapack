execute at @s run tp @s ^ ^ ^0.5
scoreboard players remove @s dke.lsn 1
execute at @s run particle minecraft:dust{color:[0.55,0.85,1.0],scale:1.1} ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
execute at @s run particle minecraft:dust{color:[0.55,0.85,1.0],scale:1.1} ^ ^ ^0.25 0 0 0 0 1 force @a[distance=..128]
execute at @s positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..0.5,limit=1] run return run function dke:cr/ib_hit
execute if score @s dke.lsn matches ..0 run return run function dke:cr/ib_stop
function dke:cr/ib_step
