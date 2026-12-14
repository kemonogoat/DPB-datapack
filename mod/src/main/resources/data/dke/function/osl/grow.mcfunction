# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v207: OBSIDIAN DISK +20 % de velocidad (paso 0.18: 10.8 / 21.6 b/s) y +10 % de tamano (9.625 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v206: OBSIDIAN DISK 25 % mas grande (8.75 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v203: el disco se abre en 20 ticks (la llorosa un poco mas fina para que no parpadee) / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute as @e[type=minecraft:block_display,tag=dke.osl.s0] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-4.8125f,-0.2f,-4.8125f],scale:[9.625f,0.4f,9.625f]}}
execute as @e[type=minecraft:block_display,tag=dke.osl.s1] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-4.8125f,-0.175f,-4.8125f],scale:[9.625f,0.35f,9.625f]}}
