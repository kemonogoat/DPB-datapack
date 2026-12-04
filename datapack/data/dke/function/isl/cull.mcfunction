# Ultimate v164: ISLA JARDIN: cada segundo, fuera de la pelea (sin dragon con dke.started), los endermans y mutant endermans sin tags de la isla central desaparecen (al vacio, sin soltar nada); v164: antes no corria si habia cualquier dragon / ejecutor: servidor (tick_1s) / forzar: function dke:isl/cull
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] run return 0
execute in minecraft:the_end as @e[type=#dke:isl_ender,tag=,x=0,y=60,z=0,distance=..170] at @s run tp @s ~ -400 ~
