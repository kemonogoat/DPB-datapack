# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/wave/land   La cuadricula toca el suelo: fin de la oleada; la siguiente empieza en el tick siguiente
execute as @a[x=-112,y=-64,z=-112,dx=224,dy=420,dz=224] at @s run function dke:grid/sound/land
execute as @a[x=-112,y=-64,z=-112,dx=224,dy=420,dz=224,gamemode=!spectator] at @s run function dke:grid/fx/player
function dke:hc/on_land
scoreboard players add #wave ender_grid 1
scoreboard players set #t ender_grid -1
execute if score #waves ender_grid matches 1.. if score #wave ender_grid >= #waves ender_grid run function dke:grid/wave/finish
