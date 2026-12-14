# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/tick   (as server, in the_end) Una llamada por tick
# #t: 0 = inicio de oleada | 1..#hold = quieta arriba | #hold+1..#hold+#fall = cayendo | al final: aterriza y empieza la siguiente
# v34: pausa entre cuadriculas (FURIOUS HYPERCHARGE)
execute if score #rest ender_grid matches 1.. run return run scoreboard players remove #rest ender_grid 1
execute if score #t ender_grid matches 0 run function dke:grid/wave/start
scoreboard players operation #gyp ender_grid = #gy ender_grid
function dke:grid/wave/height
execute as @a[x=-112,y=-64,z=-112,dx=224,dy=420,dz=224] at @s run function dke:grid/sound/play
# dano (solo mientras cae)
execute if score #t ender_grid > #hold ender_grid as @a[x=-112,y=-64,z=-112,dx=224,dy=420,dz=224,gamemode=!creative,gamemode=!spectator,tag=!eg_hit] at @s run function dke:grid/hit/check
# aterrizaje
execute if score #k ender_grid = #fall ender_grid run function dke:grid/wave/land
scoreboard players add #t ender_grid 1
