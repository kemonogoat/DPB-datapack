# tornado:seat/release   (as seat, at seat)
# Suelta al pasajero (si hay) y elimina el asiento
execute on passengers run function tornado:player/free
kill @s
