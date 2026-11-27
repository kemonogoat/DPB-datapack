tag @e[type=minecraft:marker,tag=dke.ds.gp] remove dke.ds.dst
scoreboard players operation $dst dke.ds = @s dke.ds2
execute as @e[type=minecraft:marker,tag=dke.ds.gp] if score @s dke.ds = $dst dke.ds run tag @s add dke.ds.dst
