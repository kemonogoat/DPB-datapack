# Ultimate v206: OBSIDIAN DISK 25 % mas grande (8.75 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v203: el disco se abre en 20 ticks (la llorosa un poco mas fina para que no parpadee) / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute as @e[type=minecraft:block_display,tag=dke.osl.s0] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-4.375f,-0.2f,-4.375f],scale:[8.75f,0.4f,8.75f]}}
execute as @e[type=minecraft:block_display,tag=dke.osl.s1] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-4.375f,-0.175f,-4.375f],scale:[8.75f,0.35f,8.75f]}}
