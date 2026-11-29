# Ultimate v154: avance de la musica de la raid (cada tick con $pmn 5 o 9). 5 = intro de la oleada $rmw ($pmli ticks) -> 6 su tema en bucle | 9 = outro (Ultimate v160: 942 ticks) -> 0 silencio. Al cambiar de pista se borra dke.pmh para que cada jugador arranque la nueva / ejecutor: servidor (p1m_tick) / forzar: function dke:music/rm_set
scoreboard players add $pmt dke.compat 1
execute if score $pmn dke.compat matches 5 if score $pmt dke.compat >= $pmli dke.compat run scoreboard players reset @a dke.pmh
execute if score $pmn dke.compat matches 5 if score $pmt dke.compat >= $pmli dke.compat run scoreboard players set $pmn dke.compat 6
execute if score $pmn dke.compat matches 9 if score $pmt dke.compat matches 942.. run scoreboard players reset @a dke.pmh
# Ultimate v155: tras el outro, silencio hasta la Chaos Prison ($pmn 0)
execute if score $pmn dke.compat matches 9 if score $pmt dke.compat matches 942.. run scoreboard players set $pmn dke.compat 0
