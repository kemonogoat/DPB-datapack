scoreboard players add $try dke.cb 1
function dke:cb/mk_p2_raw
execute if score $try dke.cb matches ..40 as @e[type=minecraft:marker,tag=dke.cb.p2] at @s if entity @e[type=minecraft:marker,tag=dke.cb.p1,distance=..25,limit=1] run kill @s
execute if score $try dke.cb matches ..40 unless entity @e[type=minecraft:marker,tag=dke.cb.p2,limit=1] run function dke:cb/mk_p2_try
