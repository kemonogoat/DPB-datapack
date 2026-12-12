execute if score $ri dke.cb matches 6.. run return 0
execute store result storage dke:cb a.yaw int 1 run random value 0..359
execute store result storage dke:cb a.r int 1 run random value 8..42
data modify storage dke:cb a.tag set value "cand"
function dke:cb/rp with storage dke:cb a
scoreboard players add $try dke.cb 1
execute if score $try dke.cb matches ..80 as @e[type=minecraft:marker,tag=dke.cb.mk] at @s if entity @e[type=minecraft:item_display,tag=dke.cb.rod,distance=..16,limit=1] run return run function dke:cb/rod_rej
execute as @e[type=minecraft:marker,tag=dke.cb.mk] at @s run function dke:cb/rod_ok
function dke:cb/rod_try
