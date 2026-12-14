# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# ejecutor: marcador de celda (en su posicion), al caer la cuadricula. Jugador dentro de la celda (a mas de 0,8 de las lineas) = golden spear
execute store result score #mx ender_grid run data get entity @s Pos[0] 100
execute store result score #mz ender_grid run data get entity @s Pos[2] 100
execute as @a[predicate=dke:dragon_lair,gamemode=!spectator,tag=!dke.egs] at @s run function dke:hc/cc
