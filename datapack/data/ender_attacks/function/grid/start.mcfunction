# ender_attacks:grid/start   Inicia el ataque: #waves oleadas seguidas (cuadricula que aparece a y=#top_y, 1 s quieta, cae 2 s, y apenas cae aparece la siguiente).
# Se puede llamar desde el dragon (cualquier dimension): todo se ejecuta en el End. Una sola vez; si ya esta activo no hace nada.
function ender_attacks:grid/init
execute if score #run ender_grid matches 1 run return fail
scoreboard players set #run ender_grid 1
scoreboard players set #t ender_grid 0
scoreboard players set #rest ender_grid 0
scoreboard players set #wave ender_grid 0
scoreboard players operation #top ender_grid = #top_y ender_grid
scoreboard players operation #top ender_grid *= #100 ender_grid
scoreboard players operation #floor ender_grid = #floor_y ender_grid
scoreboard players operation #floor ender_grid *= #100 ender_grid
scoreboard players operation #range ender_grid = #top ender_grid
scoreboard players operation #range ender_grid -= #floor ender_grid
scoreboard players operation #gy ender_grid = #top ender_grid
function ender_attacks:grid/loop
