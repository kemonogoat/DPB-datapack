# Ultimate v89: si el dialogo se SALTA (golpe al mob central antes de qt=1976) se para TODA la musica (intermission/intro a medias) y la de Prime arranca 6 ticks despues (compat/music_tick), no en el mismo tick que los stopsound. Ejecutor: global (seq_run/seq_tick). Forzar: golpear al mob central durante el dialogo
# Fin del dialogo (normal o por salto): dragon libre en fase 2, cristales regenerados, limpieza.
scoreboard players set $m2s dke.compat 0
execute unless score $qt dke.compat matches 1976.. run scoreboard players set $m2s dke.compat 1
title @a[predicate=dke:dragon_lair] clear
stopsound @a * dke:music.trial_intro
stopsound @a * dke:music.inter
execute as @e[tag=dke.seqmob] at @s run particle minecraft:poof ~ ~0.5 ~ 0.3 0.5 0.3 0.05 15 force
kill @e[tag=dke.seqmob]
execute as @e[type=minecraft:ender_dragon,tag=dke.seqd] run function dke:compat/seq_release
function dke:compat/seq_cleanup
function dke:compat/seq_regen
# v55: empieza la musica de la fase 2 (Trial of the Insane, bucle)
execute unless score $m2s dke.compat matches 1 run function dke:compat/music2_begin
execute if score $m2s dke.compat matches 1 run function dke:music/stop_all
execute if score $m2s dke.compat matches 1 run stopsound @a music
execute if score $m2s dke.compat matches 1 run scoreboard players set $m2d dke.compat 6
scoreboard players set $m2s dke.compat 0
# DPB mod 1.0.2i: aparece el dragon Prime: ahora si se corrompen las torres (cristales y rocas incrustadas; en Chaos Prison no hay)
dpbhook island bloom
# DPB mod 1.0.4: al empezar Prime se tapan los hoyos y escalones del suelo (relieve del jardin en end stone) / ejecutor: servidor / forzar: /dpbhook island heal
dpbhook island heal
# DPB mod 1.0.3: durante Prime el cielo queda limpio (sin niebla ni color cambiado: se ve la skybox) / forzar: /dpbvfx skyclear 1
execute in minecraft:the_end run dpbvfx fog 0 1
execute in minecraft:the_end run dpbvfx skyclear 1
effect clear @a minecraft:darkness
# DPB mod 1.0.8: se corta el bucle del terremoto de la invocacion
stopsound @a hostile dke:fx.earthquake
