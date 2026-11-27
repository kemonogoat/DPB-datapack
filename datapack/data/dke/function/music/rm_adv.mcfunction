# v330: avance de la musica de la raid (cada tick con $pmn 5, 7 o 9). 5 = intro (8 s) -> 6 tema oleadas 4-5 | 7 = intro (8 s) -> 8 tema final (oleadas 6-7) | 9 = raid_end (14 s) -> 1 vuelve la musica de la fase (p1_pre). Al cambiar de pista se borra dke.pmh para que cada jugador arranque la nueva.
scoreboard players add $pmt dke.compat 1
execute if score $pmn dke.compat matches 5 if score $pmt dke.compat matches 160.. run scoreboard players reset @a dke.pmh
execute if score $pmn dke.compat matches 5 if score $pmt dke.compat matches 160.. run scoreboard players set $pmn dke.compat 6
execute if score $pmn dke.compat matches 7 if score $pmt dke.compat matches 160.. run scoreboard players reset @a dke.pmh
execute if score $pmn dke.compat matches 7 if score $pmt dke.compat matches 160.. run scoreboard players set $pmn dke.compat 8
execute if score $pmn dke.compat matches 9 if score $pmt dke.compat matches 280.. run scoreboard players reset @a dke.pmh
execute if score $pmn dke.compat matches 9 if score $pmt dke.compat matches 280.. run scoreboard players set $pmn dke.compat 1
# v363: seguro: a los 3 ticks de empezar la intro (pmn 5 o 7) se relanza una vez por si el primer playsound se perdio tras los stopsound
execute if score $pmn dke.compat matches 5 if score $pmt dke.compat matches 3 run stopsound @a * dke:music.raid_intro
execute if score $pmn dke.compat matches 7 if score $pmt dke.compat matches 3 run stopsound @a * dke:music.raid_intro
execute if score $pmn dke.compat matches 5 if score $pmt dke.compat matches 3 as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.raid_intro music @s ~ ~ ~ 1 1 1
execute if score $pmn dke.compat matches 7 if score $pmt dke.compat matches 3 as @a[predicate=dke:dragon_lair] at @s run playsound dke:music.raid_intro music @s ~ ~ ~ 1 1 1
