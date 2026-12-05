# Ultimate v203: el disco se abre en 20 ticks (la llorosa un poco mas fina para que no parpadee) / ejecutor: global / forzar: /function dke:force/obsidian_slash
execute as @e[type=minecraft:block_display,tag=dke.osl.s0] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-3.5f,-0.175f,-3.5f],scale:[7f,0.35f,7f]}}
execute as @e[type=minecraft:block_display,tag=dke.osl.s1] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-3.5f,-0.15f,-3.5f],scale:[7f,0.3f,7f]}}
