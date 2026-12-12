# Como el marcador dke.eggm (centro del huevo). v308: cae 0,0925 bloques/tick (~117 ticks = lo que dura glow_soul) con el huevo creciendo (primer 2 s) y particulas envolventes; rayos de luz (end_rod) que giran. Al tocar la bedrock coloca el huevo.
scoreboard players add @s dke.f1b 1
execute if score @s dke.f1b matches 2 run function dke:compat/egg_grow
tp @s ~ ~-0.0925 ~ ~41 ~
execute positioned ~-0.5 ~-0.5 ~-0.5 run tp @e[type=minecraft:block_display,tag=dke.egg,distance=..2,limit=1] ~ ~ ~
particle minecraft:end_rod ~ ~ ~ 0.4 0.4 0.4 0.03 3 force
particle minecraft:enchant ~ ~0.3 ~ 1.5 1.2 1.5 0.9 6 force
particle minecraft:soul_fire_flame ~ ~0.3 ~ 0.25 0.25 0.25 0.02 1 force
execute if score @s dke.f1b matches ..40 run particle minecraft:reverse_portal ~ ~ ~ 0.3 0.3 0.3 0.8 6 force
scoreboard players set $l dke.f1 0
execute rotated ~ -40 run function dke:compat/egg_ray
scoreboard players set $l dke.f1 0
execute rotated ~120 15 run function dke:compat/egg_ray
scoreboard players set $l dke.f1 0
execute rotated ~240 -10 run function dke:compat/egg_ray
execute if block ~ ~-0.7 ~ minecraft:bedrock run function dke:compat/egg_land
execute unless entity @e[type=minecraft:block_display,tag=dke.egg,distance=..2,limit=1] run kill @s
