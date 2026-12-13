execute as @e[type=minecraft:marker,tag=dke.f1twb] at @s run function dke:f1/walls_off
kill @e[type=minecraft:marker,tag=dke.f1bpos]
scoreboard players set $p2 dke.f1 0
kill @e[type=minecraft:marker,tag=dke.f1ref]
function dke:f1/atk_end
