# Ultimate v160: macro: corte directo a la pista t ($rmw); i=1 suena antes la intro 4-6 ($pmn 5, 160 ticks) y luego el tema en bucle ($pmn 6) / ejecutor: servidor / forzar: function dke:music/rm_go {t:2,i:1}
$scoreboard players set $rmw dke.compat $(t)
$scoreboard players set #i dke.compat $(i)
scoreboard players set $pmn dke.compat 6
execute if score #i dke.compat matches 1 run scoreboard players set $pmn dke.compat 5
scoreboard players set $pmt dke.compat 0
function dke:music/rm_len
# Ultimate v161: no se para el tema que se lanza en este tick (stopsound + playsound del mismo sonido en un tick = silencio); ejecutor: servidor / forzar: function dke:music/rm_go {t:1,i:0}
stopsound @a * dke:music.p1_pre
execute unless score $rmw dke.compat matches 1 run stopsound @a * dke:music.sof_r13
execute unless score $rmw dke.compat matches 2 run stopsound @a * dke:music.sof_r45
execute unless score $rmw dke.compat matches 3 run stopsound @a * dke:music.sof_brk
execute unless score $rmw dke.compat matches 4 run stopsound @a * dke:music.sof_r67
stopsound @a * dke:music.sof_outro
scoreboard players reset @a dke.pmh
execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
