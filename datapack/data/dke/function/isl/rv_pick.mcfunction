# Ultimate v172: RIO: elige la linea del rio (direccion al azar 0..179 grados, a 16..44 bloques del centro, a un lado al azar) evitando estanques, la llegada del puente, pilares, troncos y decoracion (hasta 25 intentos); guarda $rva/$rvd y storage dke:isl rv / ejecutor: servidor (isl/done o isl/river_new, chunks cargados) / forzar: function dke:isl/river_new
scoreboard players set #try dke.isl 25
function dke:isl/rv_try
scoreboard players set $rvok dke.isl 1
