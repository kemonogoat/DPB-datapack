scoreboard players set $pfw dke.compat 0
tag @a remove dke.pfd
# v362: fade de Versus al acabar la oleada 5: pasa a la intro de la oleada 6 (sin oscuridad de victoria)
execute if score $rw dke.raid matches 5 run return run function dke:music/rf_to7
stopsound @a * dke:music.raid_theme_45
stopsound @a * dke:music.raid_theme_final
stopsound @a * dke:music.raid_intro
stopsound @a * dke:music.raid_end
scoreboard players set $pmn dke.compat 12
scoreboard players set $pmt dke.compat 0
