scoreboard players set $x dke.ds 0
execute store result score $x dke.ds run data get storage dke:ds a[0]
execute if score $x dke.ds matches 0 run return run tag @s add dke.ds.done
scoreboard players operation @s dke.ds2 = $x dke.ds
data remove storage dke:ds a[0]
