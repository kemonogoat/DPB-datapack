# Ultimate v154: relanza en bucle la pista de cada jugador; $pmn 6 = tema de la oleada actual ($pmlt ticks) / ejecutor: jugador / forzar: function dke:music/p1m_tick
execute unless score @s dke.pmh matches 0.. run return run function dke:music/p1m_start
scoreboard players operation @s dke.mt = $now dke.compat
scoreboard players operation @s dke.mt -= @s dke.pmh
execute if score $pmn dke.compat matches 1 if score @s dke.mt >= $pml1 dke.compat run function dke:music/p1m_start
execute if score $pmn dke.compat matches 2 if score @s dke.mt >= $pml2 dke.compat run function dke:music/p1m_start
execute if score $pmn dke.compat matches 4 if score @s dke.mt >= $pml4 dke.compat run function dke:music/p1m_start
execute if score $pmn dke.compat matches 6 if score @s dke.mt >= $pmlt dke.compat run function dke:music/p1m_start
# Ultimate v158: $pmn 7 = la intro del descanso se repite en bucle
execute if score $pmn dke.compat matches 7 if score @s dke.mt >= $pmli dke.compat run function dke:music/p1m_start
