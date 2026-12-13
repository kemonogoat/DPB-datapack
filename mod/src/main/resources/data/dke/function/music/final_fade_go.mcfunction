# v116 (optimizado): antes 102 lineas "if score ... matches N run playsound ...ff_N"; ahora una macro. Clip ff_N = tramo N (2 s) del bucle final con fade-out de 3 s
scoreboard players operation @s dke.mt = $now dke.compat
scoreboard players operation @s dke.mt -= @s dke.mf
scoreboard players operation @s dke.mt /= $40 dke.compat
stopsound @s * dke:music.trial_fase
execute store result storage dke:music clip.n int 1 run scoreboard players get @s dke.mt
execute if score @s dke.mt matches 0..101 at @s run function dke:music/clip_ff with storage dke:music clip
scoreboard players reset @s dke.mf
