# Ultimate v221: chispas del mod; ejecutor: proyectil de hielo / forzar: Crystal Raid o Chimera
# fin del tramo: el 1.o se detiene 1 s en una esfera; el 2.o desaparece
execute at @s run function dke:dv/c {c:"sparks ~ ~ ~ dff4ff 14 0.3 14"}
execute if score @s dke.cpa matches 1.. run return run kill @s
tag @s add dke.cr.ibb
scoreboard players set @s dke.lst 0
