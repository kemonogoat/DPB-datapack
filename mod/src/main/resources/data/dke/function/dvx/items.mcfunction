# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFFD9, blanco -> FF2E4D; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v110: bloques de end stone en vuelo: estela rosa; cuando el falling_block toca el suelo (desaparece y el display queda suelto) se pone magic fire de 1 bloque. Se borran a los 6 s. Ejecutor: global (desde p2/sched si existe algun dke.dvid). Forzar: /function dke:force/dive_combo
scoreboard players add @e[type=minecraft:item_display,tag=dke.dvid] dke.dva 1
execute as @e[type=minecraft:falling_block,tag=dke.dvi] at @s run particle minecraft:dust{color:[0.18,1.0,0.851],scale:1.2} ~ ~0.4 ~ 0.1 0.1 0.1 0 1 force @a[distance=..64]
tag @e[type=minecraft:item_display,tag=dke.dvid] add dke.dvn
execute as @e[type=minecraft:falling_block,tag=dke.dvi] on passengers run tag @s remove dke.dvn
execute as @e[type=minecraft:item_display,tag=dke.dvid,tag=dke.dvn] at @s run function dke:dvx/land
execute as @e[type=minecraft:item_display,tag=dke.dvid,scores={dke.dva=120..}] run function dke:dvx/rm
