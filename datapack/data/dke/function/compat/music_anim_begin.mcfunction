# Detectada la animacion de aparicion (cristales con rayo, sin dragon). El valor de $intro_at es el tick de la animacion en que se lanza la intro (354 = 29 s de animacion - 11,3 s). Ajustable: /scoreboard players set $intro_at dke.compat <ticks>
scoreboard players set $im dke.compat 1
scoreboard players operation $intro_at dke.compat = $dlen dke.compat
scoreboard players remove $intro_at dke.compat 205
scoreboard players set $it dke.compat 0
