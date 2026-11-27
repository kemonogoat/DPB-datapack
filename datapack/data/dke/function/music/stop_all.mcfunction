function dke:music/p1m_stop
stopsound @a * dke:music.inter
stopsound @a * dke:music.trial_intro
stopsound @a * dke:music.trial_fase
scoreboard players reset @a dke.mf
scoreboard players set $mst dke.compat 0
scoreboard players set $ist dke.compat 0
scoreboard players set $ff dke.compat 0
