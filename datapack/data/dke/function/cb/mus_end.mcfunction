# Chimera muerta: ya no suena su tema; si sonaba su intro/tema vuelve Prime
execute if score $cmm dke.cb matches 1..2 run scoreboard players reset @a dke.mf
stopsound @a * dke:music.cb_intro
stopsound @a * dke:music.cb_theme
scoreboard players set $cmm dke.cb 0
tag @a remove dke.cbm
