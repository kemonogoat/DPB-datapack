# Guarda el valor actual de mobGriefing y lo desactiva mientras viva el dragon.
execute store result score $dke.prev_grief dke.compat run gamerule mobGriefing
scoreboard players set $dke.nogrief dke.compat 1
gamerule mobGriefing false
