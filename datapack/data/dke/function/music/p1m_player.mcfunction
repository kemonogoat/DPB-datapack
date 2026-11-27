execute unless score @s dke.pmh matches 0.. run return run function dke:music/p1m_start
scoreboard players operation @s dke.mt = $now dke.compat
scoreboard players operation @s dke.mt -= @s dke.pmh
execute if score $pmn dke.compat matches 1 if score @s dke.mt >= $pml1 dke.compat run function dke:music/p1m_start
execute if score $pmn dke.compat matches 2 if score @s dke.mt >= $pml2 dke.compat run function dke:music/p1m_start
execute if score $pmn dke.compat matches 4 if score @s dke.mt >= $pml4 dke.compat run function dke:music/p1m_start
execute if score $pmn dke.compat matches 6 if score @s dke.mt >= $pml6 dke.compat run function dke:music/p1m_start
execute if score $pmn dke.compat matches 8 if score @s dke.mt >= $pml8 dke.compat run function dke:music/p1m_start
