# tornado:test  (ejecutar como jugador: /function tornado:test)
# Invoca un tornado 12 bloques delante de ti, al nivel de tus pies
execute at @s rotated ~ 0 positioned ^ ^ ^12 run function tornado:start
tellraw @s [{"text":"[Tornado] ","color":"aqua"},{"text":"invocado 12 bloques delante. Aviso 2 s, activo 15 s. Detenerlo: /function tornado:stop","color":"gray"}]
