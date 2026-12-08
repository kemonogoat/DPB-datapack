scoreboard players add @s trueEnding_count 1

execute at @s run particle dust_color_transition{from_color:[1.000,0.000,0.973],scale:3,to_color:[0.000,0.102,1.000]} ~ ~2.5 ~ .3 .3 .3 1 1 force @a[distance=..256]

data modify entity @s DragonPhase set value 5

tp @s ~ ~-1.8 ~
# DPB mod 1.0.5: un senuelo que cae fuera de la isla (por debajo de y33 sin tocar suelo) desaparece en el borde, sin impacto en el vacio / ejecutor: senuelo / forzar: /function dke:force/triple_dive
execute if entity @s[y=-200,dy=233] run particle minecraft:reverse_portal ~ ~2 ~ 3 2 3 0.2 200 force @a[distance=..256]
execute if entity @s[y=-200,dy=233] run return run kill @s

execute unless score @s trueEnding_count matches 900.. unless block ~ ~-3 ~ #true_ending:permeable run function true_ending:boss/dive/hit
execute unless block ~ ~-2 ~ #true_ending:permeable run scoreboard players set @s trueEnding_count 900

execute if score @s trueEnding_count matches 1000.. run kill @s
