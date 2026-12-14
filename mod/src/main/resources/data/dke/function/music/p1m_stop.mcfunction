stopsound @a * dke:music.p1_pre
stopsound @a * dke:music.chaos_prison
stopsound @a * dke:music.cp_intro
stopsound @a * dke:music.cp_break_intro
stopsound @a * dke:music.cp_break
scoreboard players reset @a dke.pmh
scoreboard players set $pmn dke.compat 0
# Ultimate v154: para la musica nueva de la raid (intros/temas de las oleadas 3-7 y outro)
execute as @a run function dke:music/rm_stop
