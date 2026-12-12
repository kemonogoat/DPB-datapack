# ejecutor: emisor en el centro (qt 1549). 10 beacons a 100 bloques, uno cada 36 grados, todos a la misma velocidad (0,42 b/tick) y con la misma espiral: llegan a la vez y de forma simetrica, justo antes de que empiece a llegar el chorro
tp @s ~ ~ ~ 0 0
scoreboard players set #v0 dke.compat 420
execute rotated ~0 0 positioned ^ ^ ^100 run function dke:compat/sp_new
execute rotated ~36 0 positioned ^ ^ ^100 run function dke:compat/sp_new
execute rotated ~72 0 positioned ^ ^ ^100 run function dke:compat/sp_new
execute rotated ~108 0 positioned ^ ^ ^100 run function dke:compat/sp_new
execute rotated ~144 0 positioned ^ ^ ^100 run function dke:compat/sp_new
execute rotated ~180 0 positioned ^ ^ ^100 run function dke:compat/sp_new
execute rotated ~216 0 positioned ^ ^ ^100 run function dke:compat/sp_new
execute rotated ~252 0 positioned ^ ^ ^100 run function dke:compat/sp_new
execute rotated ~288 0 positioned ^ ^ ^100 run function dke:compat/sp_new
execute rotated ~324 0 positioned ^ ^ ^100 run function dke:compat/sp_new
