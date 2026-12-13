# Ultimate v96: los puntos se reparten mas (hasta 12 bloques del jugador en X y Z, antes 6). Ejecutor: global, posicion = jugador mas lejano. Forzar: /function dke:force/cp/t29
execute store result storage dke:f1 p.dx int 1 run random value -12..12
execute store result storage dke:f1 p.dz int 1 run random value -12..12
function dke:f1/x6t_pt2 with storage dke:f1 p
