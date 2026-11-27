# v231: sin /kill, la muerte la causa solo el dano de los sonic booms (damage 1000). 10 sonic booms desde todas las direcciones (un solo sonido audible: dedupe sfx/sb9) -> muerte instantanea; el martillo cae sobre el punto de la muerte
scoreboard players set @s dke.bdt 0
particle minecraft:sonic_boom ~6 ~1 ~ 0 0 0 0 1 force
particle minecraft:sonic_boom ~-6 ~1 ~ 0 0 0 0 1 force
particle minecraft:sonic_boom ~ ~1 ~6 0 0 0 0 1 force
particle minecraft:sonic_boom ~ ~1 ~-6 0 0 0 0 1 force
particle minecraft:sonic_boom ~4 ~1 ~4 0 0 0 0 1 force
particle minecraft:sonic_boom ~-4 ~1 ~4 0 0 0 0 1 force
particle minecraft:sonic_boom ~4 ~1 ~-4 0 0 0 0 1 force
particle minecraft:sonic_boom ~-4 ~1 ~-4 0 0 0 0 1 force
particle minecraft:sonic_boom ~ ~7 ~ 0 0 0 0 1 force
particle minecraft:sonic_boom ~ ~-1 ~ 0 0 0 0 1 force
function dke:sfx/sb9
summon minecraft:marker ~ ~ ~ {Tags:["dke.bed.m"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.bed.m,tag=!dke.bed.mi] dke.bed 0
tag @e[type=minecraft:marker,tag=dke.bed.m] add dke.bed.mi
effect clear @s minecraft:slowness
effect clear @s minecraft:blindness
damage @s 1000 minecraft:sonic_boom
