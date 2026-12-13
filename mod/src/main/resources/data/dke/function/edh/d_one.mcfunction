# Ultimate v211: EYE DASH: un cuadrado: tp al centro (rotacion de la rueda) y fotograma ($k + desfase) % 64 / ejecutor: block_display dke.edh.d / forzar: /function dke:force/eye_dash
tp @s ~ ~ ~ ~ 0
scoreboard players operation $f dke.edh = $k dke.edh
scoreboard players operation $f dke.edh += @s dke.edho
scoreboard players operation $f dke.edh %= #64 dke.edh
execute store result storage dke:edh a.f int 1 run scoreboard players get $f dke.edh
function dke:edh/d_set with storage dke:edh a
