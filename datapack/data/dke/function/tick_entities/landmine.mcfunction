scoreboard players add @s dke.time 0
execute if score @s dke.time matches 30..100 run function dke:tick_entities/landmine/bury
execute if score @s dke.time matches 100.. if entity @e[type=#dke:landmine_detect,distance=..5,limit=1] run function dke:tick_entities/landmine/explode
execute unless score @s dke.time matches 101.. run scoreboard players add @s dke.time 1
# v353: ninguna mina permanece mas de 1 minuto (1200 ticks): se retira con un pequeno destello sin explotar
scoreboard players add @s dke.mlife 1
execute if score @s dke.mlife matches 1200.. run particle minecraft:poof ~ ~0.3 ~ 0.3 0.3 0.3 0.05 8 force @a[distance=..64]
execute if score @s dke.mlife matches 1200.. run kill @s
