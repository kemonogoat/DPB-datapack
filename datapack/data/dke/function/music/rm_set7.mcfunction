# v330: musica de la raid: intro de la oleada 6. Sustituye a dke:music.p1_pre ($pmn=7); p1m_tick/rm_adv encadenan el tema siguiente.
scoreboard players set $pmn dke.compat 7
scoreboard players set $pmt dke.compat 0
stopsound @a * dke:music.p1_pre
stopsound @a * dke:music.raid_intro
stopsound @a * dke:music.raid_theme_45
stopsound @a * dke:music.raid_theme_final
stopsound @a * dke:music.raid_end
scoreboard players reset @a dke.pmh
# v333: arranque inmediato para los jugadores de la isla (sin esperar al siguiente tick de p1m_player)
execute as @a[predicate=dke:dragon_lair] at @s run function dke:music/p1m_start
