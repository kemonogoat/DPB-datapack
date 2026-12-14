# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v93 RAIN AMETHYST (Prime, id 29): una amatista en un punto al azar del area y repite ($rn). Ejecutor: marker del centro. Forzar: /function dke:force/rain_amethyst
execute store result storage dke:ra s.y int 1 run random value 0..359
$execute store result storage dke:ra s.d int 1 run random value $(a)..$(b)
function dke:ra/sprout_at with storage dke:ra s
scoreboard players remove $rn dke.ra 1
$execute if score $rn dke.ra matches 1.. run function dke:ra/sprout_one {a:$(a),b:$(b)}
