# Ultimate v190: tick 40: suena 1 vez el tema de la intro de Chaos Prison (dke:music.cp_intro_theme, fade in, 171 ticks hasta la pausa del tick 211), el ojo baja lento al centro de la figura (60 ticks) y empieza la orbita horizontal / ejecutor: servidor (s3) / forzar: automatico
stopsound @a music dke:music.sof_outro
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cp_intro_theme music @s ~ ~ ~ 1 1 1
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] run data modify entity @s teleport_duration set value 59
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run tp @s ~ ~ ~
function dke:p1s/sp_init
