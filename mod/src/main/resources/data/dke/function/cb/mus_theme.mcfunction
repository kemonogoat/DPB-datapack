# suena el tema de Chimera Blaze (124,12 s = 2482 ticks)
scoreboard players set $cmm dke.cb 2
scoreboard players set $cmt dke.cb 0
stopsound @a * dke:music.cb_intro
stopsound @a * dke:music.trial_fase
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
tag @a[predicate=dke:music_zone] add dke.cbm
