# Ultimate v158: musica de la oleada $rw (3-7): oleadas 4-7 = corte directo a su intro ($pmn 5, rm_adv pasa al tema $pmn 6); oleada 3 = directo a su tema ($pmn 6), porque su intro ya sono en el descanso (rm_rest). Oleada en $rmw y duraciones en $pmli/$pmlt / ejecutor: servidor (raid/next) / forzar: scoreboard players set $rw dke.raid N y function dke:music/rm_set
execute unless score $rw dke.raid matches 3..7 run return 0
scoreboard players operation $rmw dke.compat = $rw dke.raid
scoreboard players set $pmn dke.compat 5
execute if score $rmw dke.compat matches 3 run scoreboard players set $pmn dke.compat 6
scoreboard players set $pmt dke.compat 0
function dke:music/rm_len
# corte directo: se para lo anterior, nunca la pista que se va a lanzar en este tick
stopsound @a * dke:music.p1_pre
execute unless score $pmn dke.compat matches 5 run stopsound @a * dke:music.sof_w3_intro
execute unless score $rmw dke.compat matches 4 run stopsound @a * dke:music.sof_w4_intro
execute unless score $rmw dke.compat matches 5 run stopsound @a * dke:music.sof_w5_intro
execute unless score $rmw dke.compat matches 6 run stopsound @a * dke:music.sof_w6_intro
execute unless score $rmw dke.compat matches 7 run stopsound @a * dke:music.sof_w7_intro
execute if score $rmw dke.compat matches 4.. run stopsound @a * dke:music.sof_w3_intro
execute unless score $pmn dke.compat matches 6 run stopsound @a * dke:music.sof_w3
stopsound @a * dke:music.sof_w4
stopsound @a * dke:music.sof_w5
stopsound @a * dke:music.sof_w6
stopsound @a * dke:music.sof_w7
stopsound @a * dke:music.sof_outro
scoreboard players reset @a dke.pmh
execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
