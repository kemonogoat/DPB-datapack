# DPB mod 1.0.57: laser TRU.E hecho desde cero (lines telaser, vfx.client.TeLaser): haz magenta con nucleo blanco, helices y orbe en la boca; humo, destello y chispas en el choque y rastro quemado en el suelo; el cliente lo dibuja desde el dragon en cada fotograma (fluido) / ejecutor: dragon TRU.E / forzar: /dpb attack cp/a7
# DPB mod 1.0.28: laser de TRU.E: el mod lo dibuja con lineas (colores complementarios de Duo, nucleo blanco, helice, pulsos y choque; lines tbeam busca el primer bloque hasta 128) y el raycast solo hace el dano. Ejecutor: dragon TRU.E, en el origen del laser y con su giro; $(b) 0/1 = cual de los 2 lasers. Forzar: el laser de la Chaos Prison
$dpbvfx lines telaser ^ ^ ^ 128 $(b) FF3CE0 3
function true_ending:boss/laser/raycast
