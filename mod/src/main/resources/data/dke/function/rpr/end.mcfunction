# DPB mod 1.0.69: parte de REAPER (Prime)
kill @e[type=minecraft:marker,tag=dke.rpr.lk]
kill @e[type=minecraft:marker,tag=dke.rpr.o]
execute as @e[type=minecraft:ender_dragon,tag=dke.rpr.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.rpr.mark] remove dke.rpr.mark
tag @a remove dke.rpr.t
scoreboard players set $rp dke.sq 0
scoreboard players set $rs dke.sq 0
scoreboard players set $rh dke.sq 0
