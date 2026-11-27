execute store result score $ca dke.ds run data get storage dke:ds wa[0]
data remove storage dke:ds wa[0]
execute store result score $cb dke.ds run data get storage dke:ds wb[0]
data remove storage dke:ds wb[0]
execute as @e[type=minecraft:marker,tag=dke.ds.cp] if score @s dke.ds = $ca dke.ds run tag @s add dke.ds.ca
execute as @e[type=minecraft:marker,tag=dke.ds.cp] if score @s dke.ds = $cb dke.ds run tag @s add dke.ds.cb
execute as @e[type=minecraft:marker,tag=dke.ds.cp] if score @s dke.ds = $ca dke.ds at @s run playsound minecraft:block.beacon.activate hostile @a[distance=..250] ~ ~ ~ 4.2 1.4
execute as @e[type=minecraft:marker,tag=dke.ds.cp] if score @s dke.ds = $cb dke.ds at @s run playsound minecraft:block.beacon.activate hostile @a[distance=..250] ~ ~ ~ 4.2 1.8
execute as @e[type=minecraft:marker,tag=dke.ds.cp] if score @s dke.ds = $ca dke.ds at @s run particle end_rod ~ ~ ~ 1 1 1 0.3 40 force @a[distance=..250]
execute as @e[type=minecraft:marker,tag=dke.ds.cp] if score @s dke.ds = $cb dke.ds at @s run particle end_rod ~ ~ ~ 1 1 1 0.3 40 force @a[distance=..250]
execute if score $s dke.ds matches 1.. run function dke:ds/mkseg
scoreboard players operation $pa dke.ds = $ca dke.ds
scoreboard players operation $pb dke.ds = $cb dke.ds
scoreboard players add $s dke.ds 1
