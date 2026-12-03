# Ultimate v182: macro a,d,m,o: numero de fotograma = ((t - a) / d) % m + o (devuelve el valor) / ejecutor: servidor (si/draw) / forzar: automatico
scoreboard players operation #f dke.si = $t dke.si
$scoreboard players remove #f dke.si $(a)
$scoreboard players set #d dke.si $(d)
scoreboard players operation #f dke.si /= #d dke.si
$scoreboard players set #d dke.si $(m)
scoreboard players operation #f dke.si %= #d dke.si
$scoreboard players add #f dke.si $(o)
return run scoreboard players get #f dke.si
