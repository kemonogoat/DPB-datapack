# Ultimate v160: fin de la raid (torres destruidas): corte directo al outro dke:music.sof_outro ($pmn 9, una vez, 942 ticks) y luego silencio (welcome no vuelve) / ejecutor: servidor (p1s/to_s2) / forzar: function dke:music/rm_set9
scoreboard players set $pmn dke.compat 9
scoreboard players set $pmt dke.compat 0
stopsound @a * dke:music.p1_pre
stopsound @a * dke:music.sof_r46_intro
stopsound @a * dke:music.sof_r13
stopsound @a * dke:music.sof_r45
stopsound @a * dke:music.sof_brk
stopsound @a * dke:music.sof_r67
scoreboard players reset @a dke.pmh
execute as @a[predicate=dke:music_zone] at @s run function dke:music/p1m_start
