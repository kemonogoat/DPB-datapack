# v116: el jugador acaba de volver a entrar al mundo. Su cliente perdio toda la musica, pero sus marcas de inicio seguian puestas => silencio hasta el siguiente bucle (hasta 4 min).
# Se borran sus marcas para que p1m/final/ambient le relancen la pista que toque ya. Ejecutor: jugador (compat/music_tick)
scoreboard players reset @s dke.left
scoreboard players reset @s dke.pmh
scoreboard players reset @s dke.mf
scoreboard players reset @s dke.ma
tag @s remove dke.cbm
