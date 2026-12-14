# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
execute as @e[type=minecraft:ender_dragon,tag=dke.ds.mark,limit=1] at @s as @e[type=minecraft:marker,tag=dke.ds.sg] positioned ~ ~2 ~ facing entity @s feet run function dke:f1/sonic_start
kill @e[type=minecraft:marker,tag=dke.ds.sg]
scoreboard players set $sg dke.ds 0
