execute store result score $dx dke.cb run data get entity @s Pos[0] 10
execute store result score $dy dke.cb run data get entity @s Pos[1] 10
execute store result score $dz dke.cb run data get entity @s Pos[2] 10
data modify entity @s NoAI set value 1b
tp @s 0 20 0
