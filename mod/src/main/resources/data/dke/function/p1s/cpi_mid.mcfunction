# Ultimate v190: tick 40: suena 1 vez el tema de la intro de Chaos Prison (dke:music.cp_intro_theme, fade in, 171 ticks hasta la pausa del tick 211), el ojo baja lento al centro de la figura (60 ticks) y empieza la orbita horizontal / ejecutor: servidor (s3) / forzar: automatico
# DPB mod 1.0.2j: el ojo ya esta en el centro desde cpi_start (no baja)
stopsound @a music dke:music.sof_outro
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cp_intro_theme music @s ~ ~ ~ 1 1 1
function dke:p1s/sp_init
