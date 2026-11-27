# v116 BALAS DE SHULKER RECTAS. Sustituye al anillo de 12 balas teledirigidas (hacian una "pared" y zigzagueaban).
# Ejecutor: cualquiera, en la posicion de origen (dragon / centro). Macro: d = distancia del racimo al origen, h = altura.
# Se forma un racimo de 12 balas entre el origen y un jugador al azar (fuera del hitbox del dragon) y se disparan UNA A UNA (cada 4 ticks) en linea recta al jugador.
$execute facing entity @r[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] feet rotated ~ 0 positioned ^ ^$(h) ^$(d) run function dke:sb/ring
