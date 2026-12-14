# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
kill @e[type=minecraft:marker,tag=dke.ds.kj]
execute as @e[type=minecraft:ender_dragon,tag=dke.ds.pm] run tag @s remove trueEnding_inattack
execute as @e[type=minecraft:ender_dragon,tag=dke.ds.pm] at @s run function dke:ds/start
tag @e[type=minecraft:ender_dragon,tag=dke.ds.pm] remove dke.ds.pm
