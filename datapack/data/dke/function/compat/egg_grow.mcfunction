# Como el marcador dke.eggm: el huevo crece hasta su tamano real en 40 ticks (2 s)
execute as @e[type=minecraft:block_display,tag=dke.egg,distance=..2,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:40,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
