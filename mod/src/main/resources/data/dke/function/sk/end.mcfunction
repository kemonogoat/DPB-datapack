# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
kill @e[type=minecraft:marker,tag=dke.sk.o]
kill @e[type=minecraft:marker,tag=dke.sk.m]
kill @e[type=minecraft:marker,tag=dke.sk.e]
kill @e[type=minecraft:marker,tag=dke.sk.po]
kill @e[type=minecraft:marker,tag=dke.sk.pm]
tag @a remove dke.sk.t
tag @a remove dke.sk.hit
execute as @e[type=minecraft:ender_dragon,tag=dke.sk.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.sk.mark] remove dke.sk.mark
scoreboard players set $ska dke.sk 0
scoreboard players set $skc dke.sk 0
scoreboard players set $skr dke.sk 0
