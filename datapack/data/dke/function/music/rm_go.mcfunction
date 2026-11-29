# Ultimate v160: macro: corte directo a la pista t ($rmw); i=1 suena antes la intro 4-6 ($pmn 5, 160 ticks) y luego el tema en bucle ($pmn 6) / ejecutor: servidor / forzar: function dke:music/rm_go {t:2,i:1}
$scoreboard players set $rmw dke.compat $(t)
$scoreboard players set #i dke.compat $(i)
scoreboard players set $pmn dke.compat 6
execute if score #i dke.compat matches 1 run scoreboard players set $pmn dke.compat 5
scoreboard players set $pmt dke.compat 0
function dke:music/rm_len
stopsound @a * dke:music.p1_pre
stopsound @a * dke:music.sof_r13
stopsound @a * dke:music.sof_r45
stopsound @a * dke:music.sof_brk
stopsound @a * dke:music.sof_r67
stopsound @a * dke:music.sof_outro
scoreboard players reset @a dke.pmh
execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
