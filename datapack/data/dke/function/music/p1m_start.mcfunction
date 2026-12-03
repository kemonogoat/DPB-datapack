# Ultimate v160: 5 = intro 4-6, 6 = tema de la pista $rmw (1 tema 1-3, 2 tema 4-5, 3 break, 4 finals), 9 = outro / Ultimate v154: lanza la pista de $pmn al jugador; 5/6 = intro/tema de la oleada $rmw, 9 = outro de la raid / ejecutor: jugador / forzar: execute as @p at @s run function dke:music/p1m_start
# Ultimate v182: temas de la raid con volumen 10000 = alcance enorme: no se apagan al alejarse del punto donde empezaron (el volumen real sigue al 100 %) / ejecutor: jugador / forzar: execute as @p at @s run function dke:music/p1m_start
execute if score $pmn dke.compat matches 1 at @s run playsound dke:music.p1_pre music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 2 at @s run playsound dke:music.chaos_prison music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 3 at @s run playsound dke:music.cp_break_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 4 at @s run playsound dke:music.cp_break music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 9 at @s run playsound dke:music.sof_outro music @s ~ ~ ~ 10000 1 1
execute if score $pmn dke.compat matches 5 at @s run playsound dke:music.sof_r46_intro music @s ~ ~ ~ 10000 1 1
execute if score $pmn dke.compat matches 6 if score $rmw dke.compat matches 1 at @s run playsound dke:music.sof_r13 music @s ~ ~ ~ 10000 1 1
execute if score $pmn dke.compat matches 6 if score $rmw dke.compat matches 2 at @s run playsound dke:music.sof_r45 music @s ~ ~ ~ 10000 1 1
execute if score $pmn dke.compat matches 6 if score $rmw dke.compat matches 3 at @s run playsound dke:music.sof_brk music @s ~ ~ ~ 10000 1 1
execute if score $pmn dke.compat matches 6 if score $rmw dke.compat matches 4 at @s run playsound dke:music.sof_r67 music @s ~ ~ ~ 10000 1 1
# Ultimate v183: el inicio del jugador se marca AL FINAL: si el tick se corta antes del playsound (limite de comandos), dke.pmh queda vacio y p1m_player lo reintenta el tick siguiente / ejecutor: jugador / forzar: execute as @p at @s run function dke:music/p1m_start
scoreboard players operation @s dke.pmh = $now dke.compat
