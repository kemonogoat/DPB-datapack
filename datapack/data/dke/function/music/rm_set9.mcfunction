# Ultimate v154: fin de la raid: corte directo a dke:music.sof_outro ($pmn 9, una vez, 169 ticks); rm_adv vuelve luego a p1_pre / ejecutor: servidor (raid/victory) / forzar: function dke:music/rm_set9
scoreboard players set $pmn dke.compat 9
scoreboard players set $pmt dke.compat 0
stopsound @a * dke:music.p1_pre
stopsound @a * dke:music.sof_w3_intro
stopsound @a * dke:music.sof_w4_intro
stopsound @a * dke:music.sof_w5_intro
stopsound @a * dke:music.sof_w6_intro
stopsound @a * dke:music.sof_w7_intro
stopsound @a * dke:music.sof_w3
stopsound @a * dke:music.sof_w4
stopsound @a * dke:music.sof_w5
stopsound @a * dke:music.sof_w6
stopsound @a * dke:music.sof_w7
scoreboard players reset @a dke.pmh
execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
