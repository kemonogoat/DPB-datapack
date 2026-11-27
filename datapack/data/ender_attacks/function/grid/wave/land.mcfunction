# ender_attacks:grid/wave/land   La cuadricula toca el suelo: fin de la oleada; la siguiente empieza en el tick siguiente
execute as @a[x=-112,y=-64,z=-112,dx=224,dy=420,dz=224] at @s run function ender_attacks:grid/sound/land
execute as @a[x=-112,y=-64,z=-112,dx=224,dy=420,dz=224,gamemode=!spectator] at @s run function ender_attacks:grid/fx/player
function #ender_attacks:grid/wave_land
scoreboard players add #wave ender_grid 1
scoreboard players set #t ender_grid -1
execute if score #waves ender_grid matches 1.. if score #wave ender_grid >= #waves ender_grid run function ender_attacks:grid/wave/finish
