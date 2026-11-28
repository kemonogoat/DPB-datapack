Dragon Prime Battle - Ultimate v142 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v142]
- QTE de la espada: las partes de pulsar W ya no tienen limite de tiempo real: si se acaba el 1,5 s, esa parte vuelve a empezar sola sin castigo (qte/sword_w_retry, sonido grave). Solo se puede fallar el clic izquierdo/derecho. qte/clear corta los reintentos.

[Ultimate v141]
- QTE de la espada: el pulsar rapido es con la W (antes E) y la tecla suelta es clic izquierdo o clic derecho al azar (antes W/A/S/D/espacio). Mismos tiempos (W 1,5 s + clic 1 s + W 1,5 s). Cambio en qte/setup.

[Ultimate v140]
- QTE de la espada en cadena: pulsar E 1,5 s (6) -> pausa de 6 ticks con aviso (sonido y la espada brilla) -> una tecla al azar (W/A/S/D/espacio) 1 sola vez en 1 s -> pulsar E 1,5 s (6). Mismo total de E que antes (12 en 3 s). Fallar cualquier parte = fallo (reintento a los 2 s). Nuevas: qte/sword_a_ok, sword_k_ok, sword_glow, stage_tick; QTE del mod dke_sword_a / _k / _b (qte/setup).

[Ultimate v139]
- PRUEBA QTE (mod qte_engine): /function dke:qte/test_sword. Una espada de diamante cae 4 bloques delante, se clava en el suelo (temblor, polvo, sonido). Clic derecho en ella: QTE "mash" de la tecla E (12 pulsaciones en 3 s). Exito: sale del suelo y la recibes; fallo: sigue clavada y puedes reintentar a los 2 s. Funciones dke:qte/* (los comandos qte van en macros: sin el mod el datapack carga igual). Borrar: /function dke:qte/clear.

[Ultimate v138]
- ender_attacks juntado dentro de dke: ENDER GRID, BILINEAR y TRILINEAR BOUNCING ahora son dke:grid/*, dke:bilinear/*, dke:trilinear/* (ganchos sustituidos por llamadas directas a dke:hc/on_*; carpeta ender_attacks borrada).
- Encendido al entrar al End: el datapack no hace nada hasta que un jugador entra por primera vez al End (dke:gate/tick, $on dke.gate; a mano: dke:gate/on / gate/off). Modo reposo: tras 60 s sin pelea, los efectos sobrantes de los ataques corren 1 vez por segundo.
- Optimizacion: limit=1 en 1494 comprobaciones "if/unless entity"; f1/tick busca el dragon 1 vez por tick.
- Arreglos: tag dke:unstable ya carga (sin bloques de versiones nuevas); SOUL DRILL usa $usdr (compartia $usd con SUPER DIVE); borrada true_ending:other/kill_dragon_play_music (sin uso, sonido inexistente).
