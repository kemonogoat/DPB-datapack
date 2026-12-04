# Ultimate v162: ambiente del End fuera de la pelea = welcome (dke:music.p1_pre, antes ascent) / ejecutor: jugador / forzar: execute as @p at @s run function dke:music/amb_start
scoreboard players operation @s dke.ma = $now dke.compat
execute at @s run playsound dke:music.p1_pre music @s ~ ~ ~ 1 1 1
