stopsound @a * dke:music.cb_theme
scoreboard players set $cmm dke.cb 3
scoreboard players set $cmt dke.cb 0
execute as @a[predicate=dke:music_zone] run function dke:music/final_start
function dke:cb/fw_dragon
tag @a remove dke.cbm
