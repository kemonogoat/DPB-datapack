# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFE14D, blanco -> 4D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v203: el disco son 2 cuadrados (dke.osl.s0 / s1) / ejecutor: global / forzar: /function dke:force/obsidian_disk
# Ultimate v202: tick del disco: invocacion ($ph 1, 30 ticks), viaje ($ph 2), corte de la torre ($ph 3, 600 ticks) y desaparicion ($ph 4); giro y chispas del borde siempre / ejecutor: global (compat/phase_tick) / forzar: /function dke:force/obsidian_disk
execute if score $osa dke.osl matches 1.. run scoreboard players remove $osa dke.osl 1
execute unless entity @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run return run function dke:osl/clean
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return run function dke:osl/clean
scoreboard players add $t dke.osl 1
# DPB mod 1.0: aro de sierra del mod alrededor del disco (estela que gira y chispas del borde), renovado cada 10 ticks / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute if score 10tick trueEnding_clock matches 1 run dpbvfx spin @e[type=minecraft:marker,tag=dke.osl.c,limit=1] disk 6.6 ffe14d 14
execute as @e[type=minecraft:block_display,tag=dke.osl.d] at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] rotated as @s run tp @s ~ ~ ~ ~20 0
execute as @e[type=minecraft:block_display,tag=dke.osl.s0,limit=1] at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] rotated as @s run function dke:osl/rim
execute as @e[type=minecraft:block_display,tag=dke.osl.s1,limit=1] at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] rotated as @s run function dke:osl/rim
execute if score $ph dke.osl matches 1 run function dke:osl/p_sum
execute if score $ph dke.osl matches 2 run function dke:osl/p_mv
execute if score $ph dke.osl matches 3 run function dke:osl/p_cut
execute if score $ph dke.osl matches 4 if score $t dke.osl matches 12.. run function dke:osl/clean
