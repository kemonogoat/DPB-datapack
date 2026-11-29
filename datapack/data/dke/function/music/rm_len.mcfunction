# Ultimate v160: duracion en ticks de la intro 4-6 ($pmli) y del tema de la pista $rmw ($pmlt) / ejecutor: servidor / forzar: function dke:music/rm_len
scoreboard players set $pmli dke.compat 160
execute if score $rmw dke.compat matches 1 run scoreboard players set $pmlt dke.compat 1610
execute if score $rmw dke.compat matches 2 run scoreboard players set $pmlt dke.compat 4480
execute if score $rmw dke.compat matches 3 run scoreboard players set $pmlt dke.compat 668
execute if score $rmw dke.compat matches 4 run scoreboard players set $pmlt dke.compat 5120
