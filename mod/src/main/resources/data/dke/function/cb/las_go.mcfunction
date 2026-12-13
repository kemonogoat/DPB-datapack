# ejecutor: Chimera. $ls: 1 laser pequeno, 2 grande
scoreboard players set $n dke.cb 0
execute if score $ls dke.cb matches 1 positioned ~ ~0.9 ~ facing entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] feet run function dke:cb/las_s
execute if score $ls dke.cb matches 2 positioned ~ ~0.9 ~ facing entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] feet run function dke:cb/las_b
