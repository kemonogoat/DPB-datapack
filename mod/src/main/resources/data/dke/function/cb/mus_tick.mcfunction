# 2 = tema de Chimera (2482 ticks) -> 3 = tema de Prime (4053 ticks) -> 2 ...
scoreboard players add $cmt dke.cb 1
execute if score $cmm dke.cb matches 2 if score $cmt dke.cb matches 2482.. run function dke:cb/mus_to_prime
execute if score $cmm dke.cb matches 3 if score $cmt dke.cb matches 4053.. run function dke:cb/mus_to_cb
# v116: el tema de Chimera tambien suena a quien entra en la zona (o vuelve al mundo) con el tema ya en marcha; al salir de la zona se corta
execute if score $cmm dke.cb matches 2 as @a[predicate=dke:music_zone,tag=!dke.cbm] at @s run playsound dke:music.cb_theme music @s ~ ~ ~ 1 1 1
execute if score $cmm dke.cb matches 2 run tag @a[predicate=dke:music_zone] add dke.cbm
execute as @a[predicate=!dke:music_zone,tag=dke.cbm] run stopsound @s * dke:music.cb_theme
tag @a[predicate=!dke:music_zone,tag=dke.cbm] remove dke.cbm
