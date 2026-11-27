# v116 (optimizado): antes eran 112 lineas "if score ... matches N run playsound ...rf_N"; ahora una macro. Clip rf_N = tramo N (2 s) de la pista con fade-out de 3 s
stopsound @s * dke:music.raid_theme_45
stopsound @s * dke:music.raid_theme_final
stopsound @s * dke:music.raid_intro
execute store result storage dke:music clip.n int 1 run scoreboard players get @s dke.mt
execute if score @s dke.mt matches 0..111 run function dke:music/clip_rf with storage dke:music clip

