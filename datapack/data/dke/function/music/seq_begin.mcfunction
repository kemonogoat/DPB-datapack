# v70: se llama desde seq_start (el dragon de la fase 1 "muere": explosion + huevo). la intermission (1727 ticks) arranca para acabar justo cuando empieza la intro final (qt=1549):
# inicio = muerte + $tpre (ticks hasta que el huevo toca el suelo, aprendido) + 1549 - 1727, con minimo 25 ticks.
scoreboard players set $mst dke.compat 3
scoreboard players operation $tmp dke.compat = $tpre dke.compat
scoreboard players remove $tmp dke.compat 178
execute if score $tmp dke.compat matches ..24 run scoreboard players set $tmp dke.compat 25
scoreboard players operation $ist dke.compat = $now dke.compat
scoreboard players operation $ist dke.compat += $tmp dke.compat
