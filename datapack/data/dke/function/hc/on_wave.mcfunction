# hook de ender_attacks:grid/wave_start (ya elegidos #variant, #o1, #o2): marca cuadros con flash alrededor de cada jugador; al caer la cuadricula, quien este dentro recibe una GOLDEN SPEAR al instante
execute unless score $hcb dke.hc matches 2 run return 0
kill @e[type=minecraft:marker,tag=dke.egf]
kill @e[type=minecraft:marker,tag=dke.gsp.h]
execute as @a[predicate=dke:dragon_lair,gamemode=!spectator] at @s run function dke:hc/flag_cells
