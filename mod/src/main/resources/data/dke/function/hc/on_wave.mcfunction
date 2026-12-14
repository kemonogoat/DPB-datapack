# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# hook de dke:grid/wave_start (ya elegidos #variant, #o1, #o2): marca cuadros con flash alrededor de cada jugador; al caer la cuadricula, quien este dentro recibe una GOLDEN SPEAR al instante
execute unless score $hcb dke.hc matches 2 run return 0
kill @e[type=minecraft:marker,tag=dke.egf]
# DPB mod 1.0.28: apaga la lanza de lineas del mod antes de quitar el marcador (si no, se quedaba hasta 10 ticks). Ejecutor: el de la linea siguiente. Forzar: /dpb attack golden_spear
execute as @e[type=minecraft:marker,tag=dke.gsp.h] at @s run dpbvfx lines spear ~ ~ ~ 8 0 FFB43D 0
kill @e[type=minecraft:marker,tag=dke.gsp.h]
execute as @a[predicate=dke:dragon_lair,gamemode=!spectator] at @s run function dke:hc/flag_cells
