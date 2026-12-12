# v308: el huevo llega a la bedrock: suena broken_soul (cristal rompiendose: algo se ha liberado) y empieza el dialogo
execute align xyz run setblock ~ ~ ~ minecraft:dragon_egg
kill @e[type=minecraft:block_display,tag=dke.egg,distance=..2]
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
particle minecraft:end_rod ~ ~0.5 ~ 0 0 0 0.6 100 force
particle minecraft:block{block_state:"minecraft:glass"} ~ ~0.5 ~ 0.5 0.5 0.5 0.15 80 force
particle minecraft:block{block_state:"minecraft:purple_stained_glass"} ~ ~0.5 ~ 0.5 0.5 0.5 0.15 60 force
execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:soul.broken_soul master @s ~ ~ ~ 3 1 1
summon minecraft:marker ~ ~ ~ {Tags:["dke.seqpos"]}
function dke:compat/seq_land
kill @s
