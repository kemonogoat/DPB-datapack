# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v93 RAIN AMETHYST (Prime, id 29): marca al jugador (dke.ra.in) si su distancia horizontal a algun centro esta entre $(a) y $(b). Ejecutor: jugador. Forzar: /function dke:force/rain_amethyst
tag @s add dke.ra.pl
$execute as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:ra/chk_c {a:$(a),b:$(b)}
tag @s remove dke.ra.pl
