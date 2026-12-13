# DPB mod 1.0.28: se salta la intro de Chaos Prison (dos clics, CineSkip): pone la musica de despues, prepara la arena si aun no estaba y deja $p1i en 232 para que el siguiente tick de p1s/s3 haga el final (cpi_end: la prision estalla y empieza Chaos Prison). Ejecutor: servidor. Forzar: durante la intro, mantener los dos clics
execute unless score $p1i dke.p1s matches 1.. run function dke:p1s/cpi_start
stopsound @a music dke:music.sof_outro
stopsound @a music dke:music.cp_intro_theme
execute unless score $p1i dke.p1s matches 211.. as @a[predicate=dke:music_zone] at @s run playsound dke:music.cp_intro music @s ~ ~ ~ 1 1 1
execute unless score $bar dke.p1s matches 1 run function dke:isl/barren
scoreboard players set $bar dke.p1s 1
kill @e[type=minecraft:item_display,tag=dke.cpk]
kill @e[type=minecraft:item_display,tag=dke.cptr]
scoreboard players set $p1i dke.p1s 232
dpbvfx cinestop @a
