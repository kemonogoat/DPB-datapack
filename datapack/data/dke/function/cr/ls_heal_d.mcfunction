execute store result score $dh dke.cr run data get entity @s Health 1
scoreboard players operation $dh dke.cr += $lsh dke.cr
execute store result score $dm dke.cr run attribute @s minecraft:generic.max_health get 1
execute if score $dh dke.cr > $dm dke.cr run scoreboard players operation $dh dke.cr = $dm dke.cr
execute store result entity @s Health float 1 run scoreboard players get $dh dke.cr
particle minecraft:heart ~ ~2 ~ 3 2 3 0 25 force
particle minecraft:dust{color:[0.95,0.05,0.05],scale:2} ~ ~2 ~ 3 2 3 0 40 force
