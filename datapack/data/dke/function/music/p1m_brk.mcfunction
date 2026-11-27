# la intro del dragon libre dura 71 ticks (3,53 s); despues empieza su bucle
scoreboard players add $pmt dke.compat 1
execute if score $pmt dke.compat matches 71.. run scoreboard players reset @a dke.pmh
execute if score $pmt dke.compat matches 71.. run scoreboard players set $pmn dke.compat 4
