Dragon Prime Battle - Ultimate v143 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v143]
- ENDER BLADE con QTE (mod qte_engine, el jugador se puede mover): 0,5 s antes de cada tajo sale clic izquierdo (0,5 s); si aciertas, ese tajo no te hace dano y salen chispas + sonido de bloqueo (provisional vanilla; PENDIENTE sonido custom dke:fx.ebl.parry en EPB Resources). Con las 3 espadas bloqueadas sale el QTE del hacha (clic izquierdo 0,5 s): el hacha no golpea, sube 6 bloques girando y cae; justo antes de caer, otro clic izquierdo la lanza hacia donde miras y si pasa cerca del dragon le quita 40 HP. Si fallas, cae y se clava sin dano ni explosion. Interruptor $qte dke.compat (1/0). Nuevas: qte/ebl_setup, ebl/q_*, parry_fx, x_*.

[Ultimate v142]
- QTE de la espada: las partes de pulsar W ya no tienen limite de tiempo real: si se acaba el 1,5 s, esa parte vuelve a empezar sola sin castigo (qte/sword_w_retry, sonido grave). Solo se puede fallar el clic izquierdo/derecho. qte/clear corta los reintentos.

[Ultimate v141]
- QTE de la espada: el pulsar rapido es con la W (antes E) y la tecla suelta es clic izquierdo o clic derecho al azar (antes W/A/S/D/espacio). Mismos tiempos (W 1,5 s + clic 1 s + W 1,5 s). Cambio en qte/setup.

[Ultimate v140]
- QTE de la espada en cadena: pulsar E 1,5 s (6) -> pausa de 6 ticks con aviso (sonido y la espada brilla) -> una tecla al azar (W/A/S/D/espacio) 1 sola vez en 1 s -> pulsar E 1,5 s (6). Mismo total de E que antes (12 en 3 s). Fallar cualquier parte = fallo (reintento a los 2 s). Nuevas: qte/sword_a_ok, sword_k_ok, sword_glow, stage_tick; QTE del mod dke_sword_a / _k / _b (qte/setup).

[Ultimate v139]
- PRUEBA QTE (mod qte_engine): /function dke:qte/test_sword. Una espada de diamante cae 4 bloques delante, se clava en el suelo (temblor, polvo, sonido). Clic derecho en ella: QTE "mash" de la tecla E (12 pulsaciones en 3 s). Exito: sale del suelo y la recibes; fallo: sigue clavada y puedes reintentar a los 2 s. Funciones dke:qte/* (los comandos qte van en macros: sin el mod el datapack carga igual). Borrar: /function dke:qte/clear.
