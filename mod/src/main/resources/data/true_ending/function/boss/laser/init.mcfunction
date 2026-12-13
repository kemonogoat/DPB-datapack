# DPB mod 1.0.52: laser 14 (rojo fino con bloom, lines rbeam), siempre fino / ejecutor: dragon TRU.E / forzar: /dpb attack cp/a4
# DPB mod 1.0.28: laser de TRU.E: el mod lo dibuja con lineas (colores complementarios de Duo, nucleo blanco, helice, pulsos y choque; lines tbeam busca el primer bloque hasta 128) y el raycast solo hace el dano. Ejecutor: dragon TRU.E, en el origen del laser y con su giro; $(b) 0/1 = cual de los 2 lasers. Forzar: el laser de la Chaos Prison
$dpbvfx lines rbeam ^ ^ ^ 128 $(b) FFFFFF 3
function true_ending:boss/laser/raycast
