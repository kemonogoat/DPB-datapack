# v116 (optimizado): antes eran 65 lineas "if score ... matches N run playsound ...pf_N"; ahora una macro. Clip pf_N = tramo N (2 s) de la pista con fade-out de 3 s
stopsound @s * dke:music.p1_pre
execute store result storage dke:music clip.n int 1 run scoreboard players get @s dke.mt
execute if score @s dke.mt matches 0..64 run function dke:music/clip_pf with storage dke:music clip

