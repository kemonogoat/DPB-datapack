# ejecutor: magic charge de la lluvia. Cae a 0,5 bloques/tick (mitad que una bola de ghast); al tocar suelo explota (creeper sin cargar) y deja magic fire 10 s
tp @s ~ ~-0.5 ~
particle minecraft:flame ~ ~ ~ 0.1 0.1 0.1 0.02 2 force
particle minecraft:dust{color:[0.6,0.2,0.9],scale:1.5} ~ ~ ~ 0.15 0.15 0.15 0 2 force
execute unless entity @s[y=30,dy=400] run return run kill @s
execute unless block ~ ~-0.6 ~ minecraft:air run function dke:cb/mc_boom
