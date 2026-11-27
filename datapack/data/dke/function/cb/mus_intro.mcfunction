# intro de Chimera Blaze (21,29 s): corta el tema de Prime
scoreboard players set $cmm dke.cb 1
scoreboard players set $cmt dke.cb 0
stopsound @a * dke:music.trial_fase
stopsound @a * dke:music.cb_theme
scoreboard players reset @a dke.mf
execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.cb_intro music @s ~ ~ ~ 1 1 1
