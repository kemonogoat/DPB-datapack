# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v93 RAIN AMETHYST (Prime, id 29): calcula un punto (angulo $rag + -20..20, radio 10..30) y pone ahi el marker del centro con id $rak. Ejecutor: global. Forzar: /function dke:force/rain_amethyst
execute store result score $raj dke.ra run random value -20..20
scoreboard players operation $raj dke.ra += $rag dke.ra
execute store result storage dke:ra p.y int 1 run scoreboard players get $raj dke.ra
execute store result storage dke:ra p.d int 1 run random value 10..30
function dke:ra/place_at with storage dke:ra p
