# Restaura mobGriefing a su valor previo (si era true) al desaparecer el dragon.
execute if score $dke.prev_grief dke.compat matches 1 run gamerule mobGriefing true
scoreboard players set $dke.nogrief dke.compat 0
