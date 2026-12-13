# DPB mod 1.0.28: laser de TRU.E: el mod lo dibuja con lineas (colores complementarios de Duo, nucleo blanco, helice, pulsos y choque; lines tbeam busca el primer bloque hasta 128) y el raycast solo hace el dano. Ejecutor: dragon TRU.E, en el origen del laser y con su giro; $(b) 0/1 = cual de los 2 lasers. Forzar: el laser de la Chaos Prison
$dpbvfx lines tbeam ^ ^ ^ 128 $(b) FF13F8 3
function true_ending:boss/laser/raycast
