# v180: musica de la fase 1 del dragon (global, cada tick). $pmn: 1 = fase "¿?" (dke:music.p1_pre, bucle) | 2 = Chaos Prison (dke:music.chaos_prison, bucle) | 3 = intro de cuando el dragon se libera (dke:music.cp_break_intro, una vez) | 4 = dragon libre (dke:music.cp_break, bucle)
# Cada pista se relanza al pasar su duracion en ticks ($pml1, $pml2, $pml4). Cada jugador lleva su propio tick de inicio (dke.pmh)
execute unless score $pmn dke.compat matches 1.. run return 0
execute if score $pmn dke.compat matches 3 run function dke:music/p1m_brk
execute if score $pmn dke.compat matches 5 run function dke:music/rm_adv
execute if score $pmn dke.compat matches 7 run function dke:music/rm_adv
execute if score $pmn dke.compat matches 9 run function dke:music/rm_adv
execute if score $pmn dke.compat matches 10 run function dke:music/pf_tick
execute if score $pmn dke.compat matches 11 run function dke:music/rf_tick
execute if score $pmn dke.compat matches 12 run function dke:music/rf_wait
execute as @a[predicate=dke:dragon_lair] run function dke:music/p1m_player
execute as @a[predicate=!dke:dragon_lair,scores={dke.pmh=0..}] run function dke:music/p1m_leave
