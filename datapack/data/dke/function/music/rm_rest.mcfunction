# Ultimate v159: descanso tras la oleada $rw (2-6): corte directo a la intro de la oleada siguiente, en bucle mientras esta el shulker ($pmn 7); se corta al empezar la oleada (rm_set) / ejecutor: servidor (raid/cleared) / forzar: scoreboard players set $rw dke.raid N y function dke:music/rm_rest
execute unless score $rw dke.raid matches 2..6 run return 0
scoreboard players operation $rmw dke.compat = $rw dke.raid
scoreboard players add $rmw dke.compat 1
scoreboard players set $pmn dke.compat 7
scoreboard players set $pmt dke.compat 0
function dke:music/rm_len
# corte directo: se para lo anterior, nunca la intro que se va a lanzar en este tick
stopsound @a * dke:music.p1_pre
stopsound @a * dke:music.sof_w3
stopsound @a * dke:music.sof_w4
stopsound @a * dke:music.sof_w5
stopsound @a * dke:music.sof_w6
stopsound @a * dke:music.sof_w7
execute unless score $rmw dke.compat matches 3 run stopsound @a * dke:music.sof_w3_intro
execute unless score $rmw dke.compat matches 4 run stopsound @a * dke:music.sof_w4_intro
execute unless score $rmw dke.compat matches 5 run stopsound @a * dke:music.sof_w5_intro
execute unless score $rmw dke.compat matches 6 run stopsound @a * dke:music.sof_w6_intro
execute unless score $rmw dke.compat matches 7 run stopsound @a * dke:music.sof_w7_intro
scoreboard players reset @a dke.pmh
execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
