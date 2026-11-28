# Ultimate v154: lanza la pista de $pmn al jugador; 5/6 = intro/tema de la oleada $rmw, 9 = outro de la raid / ejecutor: jugador / forzar: execute as @p at @s run function dke:music/p1m_start
scoreboard players operation @s dke.pmh = $now dke.compat
execute if score $pmn dke.compat matches 1 at @s run playsound dke:music.p1_pre music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 2 at @s run playsound dke:music.chaos_prison music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 3 at @s run playsound dke:music.cp_break_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 4 at @s run playsound dke:music.cp_break music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 5 if score $rmw dke.compat matches 3 at @s run playsound dke:music.sof_w3_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 5 if score $rmw dke.compat matches 4 at @s run playsound dke:music.sof_w4_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 5 if score $rmw dke.compat matches 5 at @s run playsound dke:music.sof_w5_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 5 if score $rmw dke.compat matches 6 at @s run playsound dke:music.sof_w6_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 5 if score $rmw dke.compat matches 7 at @s run playsound dke:music.sof_w7_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 6 if score $rmw dke.compat matches 3 at @s run playsound dke:music.sof_w3 music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 6 if score $rmw dke.compat matches 4 at @s run playsound dke:music.sof_w4 music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 6 if score $rmw dke.compat matches 5 at @s run playsound dke:music.sof_w5 music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 6 if score $rmw dke.compat matches 6 at @s run playsound dke:music.sof_w6 music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 6 if score $rmw dke.compat matches 7 at @s run playsound dke:music.sof_w7 music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 9 at @s run playsound dke:music.sof_outro music @s ~ ~ ~ 1 1 1

# Ultimate v158: $pmn 7 = intro de la oleada $rmw en bucle durante el descanso
execute if score $pmn dke.compat matches 7 if score $rmw dke.compat matches 3 at @s run playsound dke:music.sof_w3_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 7 if score $rmw dke.compat matches 4 at @s run playsound dke:music.sof_w4_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 7 if score $rmw dke.compat matches 5 at @s run playsound dke:music.sof_w5_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 7 if score $rmw dke.compat matches 6 at @s run playsound dke:music.sof_w6_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 7 if score $rmw dke.compat matches 7 at @s run playsound dke:music.sof_w7_intro music @s ~ ~ ~ 1 1 1
