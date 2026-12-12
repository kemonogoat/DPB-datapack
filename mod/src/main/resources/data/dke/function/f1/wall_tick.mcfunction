# Como el marcador dke.f1tw (en el cristal). 200 ticks = 10 s; se retira antes si la torre muere.
scoreboard players add @s dke.f1b 1
execute if score @s dke.f1b matches 200.. run return run function dke:f1/walls_off
execute unless entity @e[type=minecraft:end_crystal,distance=..2,limit=1] run function dke:f1/walls_off
