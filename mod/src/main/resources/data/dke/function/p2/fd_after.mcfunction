# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# $fdb = ticks desde la explosion central (ultimo dive). v343: el ataque TERMINA aqui (a los 6 ticks, tras retirar al creeper mutante). Los 4 beacons N/S/E/O salen a los 3 ticks; los 4 diagonales los lanza 3 s despues p2/fd_late (fuera del ataque). La vuelta de los beacons al centro no cuenta como ataque.
scoreboard players add $fdb dke.sq 1
execute if score $fdb dke.sq matches 3 in minecraft:the_end positioned 0 0 0 positioned over motion_blocking run function dke:p2/fd_b4
execute if score $fdb dke.sq matches 6 run kill @e[type=mutantmonsters:mutant_creeper,tag=dke.fdcre]
execute if score $fdb dke.sq matches 6 run function dke:p2/fd_end
