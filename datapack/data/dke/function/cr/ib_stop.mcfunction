# fin del tramo: el 1.o se detiene 1 s en una esfera; el 2.o desaparece
execute at @s run particle minecraft:snowflake ~ ~ ~ 0.3 0.3 0.3 0.05 15 force @a[distance=..64]
execute if score @s dke.cpa matches 1.. run return run kill @s
tag @s add dke.cr.ibb
scoreboard players set @s dke.lst 0
