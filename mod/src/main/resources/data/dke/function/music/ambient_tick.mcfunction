execute store success score $ok dke.compat if score $mst dke.compat matches 0 if score $seq dke.compat matches 0 unless score $im dke.compat matches 2..
# Ultimate v180: el ambiente no suena durante la animacion de invocacion (dke:si/*) / ejecutor: servidor / forzar: automatico
execute if score $si dke.si matches 1 run scoreboard players set $ok dke.compat 0
# v80: el ambiente no suena mientras el ciclo de musica de Chimera Blaze esta activo
execute if score $st dke.cb matches 2..3 if score $cmm dke.cb matches 1..3 run scoreboard players set $ok dke.compat 0
execute if score $ok dke.compat matches 1 if score $md dke.compat matches 1 unless score $mdone dke.compat matches 1 run scoreboard players set $ok dke.compat 0
execute if score $ok dke.compat matches 1 run function dke:music/ambient_run
execute if score $ok dke.compat matches 0 if score $amb dke.compat matches 1 run function dke:music/ambient_off
