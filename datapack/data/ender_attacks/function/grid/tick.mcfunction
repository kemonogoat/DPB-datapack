# ender_attacks:grid/tick   (as server, in the_end) Una llamada por tick
# #t: 0 = inicio de oleada | 1..#hold = quieta arriba | #hold+1..#hold+#fall = cayendo | al final: aterriza y empieza la siguiente
# v34: pausa entre cuadriculas (FURIOUS HYPERCHARGE)
execute if score #rest ender_grid matches 1.. run return run scoreboard players remove #rest ender_grid 1
execute if score #t ender_grid matches 0 run function ender_attacks:grid/wave/start
scoreboard players operation #gyp ender_grid = #gy ender_grid
function ender_attacks:grid/wave/height
# que dibujar este tick: en la espera cada 4 ticks (ambas paridades); cayendo cada tick (una paridad, alterna)
scoreboard players operation #par ender_grid = #t ender_grid
scoreboard players operation #par ender_grid %= #2 ender_grid
scoreboard players set #draw ender_grid 0
scoreboard players operation #m ender_grid = #t ender_grid
scoreboard players operation #m ender_grid %= #4 ender_grid
execute if score #t ender_grid <= #hold ender_grid if score #m ender_grid matches 0 run scoreboard players set #draw ender_grid 2
execute if score #t ender_grid > #hold ender_grid run scoreboard players set #draw ender_grid 1
execute if score #draw ender_grid matches 1.. as @a[x=-112,y=-64,z=-112,dx=224,dy=420,dz=224] at @s run function ender_attacks:grid/draw/player
tag @a remove eg_drew
execute as @a[x=-112,y=-64,z=-112,dx=224,dy=420,dz=224] at @s run function ender_attacks:grid/sound/play
# dano (solo mientras cae)
execute if score #t ender_grid > #hold ender_grid as @a[x=-112,y=-64,z=-112,dx=224,dy=420,dz=224,gamemode=!creative,gamemode=!spectator,tag=!eg_hit] at @s run function ender_attacks:grid/hit/check
# aterrizaje
execute if score #k ender_grid = #fall ender_grid run function ender_attacks:grid/wave/land
scoreboard players add #t ender_grid 1
