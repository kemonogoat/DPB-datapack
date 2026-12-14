# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v202: el disco se cierra en 10 ticks (desaparece) / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute as @e[type=minecraft:block_display,tag=dke.osl.d] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f]}}
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:reverse_portal ~ ~ ~ 2.5 0.4 2.5 0.1 150 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~ ~ 2.5 0.3 2.5 0.3 80 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:block.respawn_anchor.deplete hostile @a[distance=..96] ~ ~ ~ 3 0.6
