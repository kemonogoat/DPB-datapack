# Ultimate v158: al acabar la oleada 2: corte directo a la intro de la oleada 3, en bucle durante el descanso del shulker ($pmn 7) hasta que empieza la oleada 3 (rm_set -> su tema) / ejecutor: servidor (raid/cleared) / forzar: scoreboard players set $rw dke.raid 2 y function dke:music/rm_rest
scoreboard players set $rmw dke.compat 3
scoreboard players set $pmn dke.compat 7
scoreboard players set $pmt dke.compat 0
function dke:music/rm_len
stopsound @a * dke:music.p1_pre
scoreboard players reset @a dke.pmh
execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
