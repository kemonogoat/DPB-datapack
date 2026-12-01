# Ultimate v163: ISLA JARDIN: cada segundo con la isla de pasto y sin dragon: los endermans y mutant endermans de la isla central desaparecen (al vacio, sin soltar nada) / ejecutor: servidor (tick_1s) / forzar: function dke:isl/cull
execute if entity @e[type=minecraft:ender_dragon,limit=1] run return 0
execute in minecraft:the_end as @e[type=#dke:isl_ender,tag=,x=0,y=60,z=0,distance=..170] at @s run tp @s ~ -400 ~
