# Ultimate v165: PROTECCION DE CAIDA: el jugador que cae de la isla (por debajo de y=10) vuelve a un punto al azar de la isla central (radio 15..45) 10 bloques sobre el suelo: recibe el dano de caida normal al aterrizar. Activa hasta que muere el dragon ($fpo dke.isl = 1); se reactiva al empezar cada pelea (p1s/begin) / ejecutor: jugador en el End / forzar: tp @s 200 0 0 (con la proteccion activa)
execute store result storage dke:isl f.a int 1 run random value 0..359
execute store result storage dke:isl f.r int 1 run random value 15..45
function dke:isl/fall_tp with storage dke:isl f
