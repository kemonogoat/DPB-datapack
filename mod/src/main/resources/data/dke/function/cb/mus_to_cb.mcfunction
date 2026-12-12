stopsound @a * dke:music.trial_fase
scoreboard players set $cmm dke.cb 2
scoreboard players set $cmt dke.cb 0
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
function dke:cb/fw_chimera
tag @a[predicate=dke:music_zone] add dke.cbm
