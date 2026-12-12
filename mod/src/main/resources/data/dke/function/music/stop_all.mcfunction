function dke:music/p1m_stop
stopsound @a * dke:music.inter
stopsound @a * dke:music.trial_intro
stopsound @a * dke:music.trial_fase
scoreboard players reset @a dke.mf
scoreboard players set $mst dke.compat 0
scoreboard players set $ist dke.compat 0
scoreboard players set $ff dke.compat 0
# DPB mod 1.0.26: cancela el tema de Prime pendiente ($m2d, de compat/seq_end): con /dpb skip roar sonaba encima del Final Roar / ejecutor: servidor / forzar: /dpb skip roar antes de Prime
scoreboard players set $m2d dke.compat 0
