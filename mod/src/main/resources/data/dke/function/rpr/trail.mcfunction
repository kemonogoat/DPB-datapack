# DPB mod 1.0.69: parte de REAPER (Prime)
# Ultimate v115: estela del tajo de guadana en el jugador, un fotograma por tick (0..7), alternando izq/der; el ultimo tajo (rs 40..47) dibuja los dos lados. Ejecutor: jugador objetivo. Forzar: /function dke:force/reaper
scoreboard players operation $rq dke.sq = $rs dke.sq
scoreboard players operation $rq dke.sq %= $8 dke.sq
execute store result storage dke:rpr fx.f int 1 run scoreboard players get $rq dke.sq
scoreboard players operation $k dke.sq = $rs dke.sq
scoreboard players operation $k dke.sq /= $8 dke.sq
scoreboard players operation $k dke.sq %= $2s dke.sq
execute positioned ~ ~1 ~ run function dke:rpr/trail_m with storage dke:rpr fx
