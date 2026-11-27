# tramo del laser A: de la torre $pa a la $ca
tag @e[type=minecraft:marker,tag=dke.ds.gp] remove dke.ds.dst
execute as @e[type=minecraft:marker,tag=dke.ds.gp] if score @s dke.ds = $ca dke.ds run tag @s add dke.ds.dst
execute as @e[type=minecraft:marker,tag=dke.ds.gp] if score @s dke.ds = $pa dke.ds at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.sga","dke.ds.new"]}
execute as @n[type=minecraft:marker,tag=dke.ds.new] at @s run tp @s ~ ~ ~ facing entity @n[type=minecraft:marker,tag=dke.ds.dst] feet
scoreboard players operation @n[type=minecraft:marker,tag=dke.ds.new] dke.ds2 = $ca dke.ds
tag @e[type=minecraft:marker,tag=dke.ds.new] remove dke.ds.new
# tramo del laser B: de la torre $pb a la $cb
tag @e[type=minecraft:marker,tag=dke.ds.gp] remove dke.ds.dst
execute as @e[type=minecraft:marker,tag=dke.ds.gp] if score @s dke.ds = $cb dke.ds run tag @s add dke.ds.dst
execute as @e[type=minecraft:marker,tag=dke.ds.gp] if score @s dke.ds = $pb dke.ds at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.sgb","dke.ds.new"]}
execute as @n[type=minecraft:marker,tag=dke.ds.new] at @s run tp @s ~ ~ ~ facing entity @n[type=minecraft:marker,tag=dke.ds.dst] feet
scoreboard players operation @n[type=minecraft:marker,tag=dke.ds.new] dke.ds2 = $cb dke.ds
tag @e[type=minecraft:marker,tag=dke.ds.new] remove dke.ds.new
tag @e[type=minecraft:marker,tag=dke.ds.gp] remove dke.ds.dst
