Dragon Prime Battle - Ultimate v145 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v145]
- ENDER BLADE: espada bloqueada = ya no corta (sin estela ni dano); aparece girada, entra, choca con chispas, rebota y tiembla (ebl/blk_l, blk_r, sb_one). Hacha de canto que gira de punta a mango como para clavarse; lanzada va a 6 bloques por tick (antes 1,8) en 3 tramos con comprobacion de golpe (ebl/x_step) y gira una vuelta cada 4 ticks.

[Ultimate v144]
- Arreglo QTE de ENDER BLADE: no aparecia porque reaction_choice exige 2 teclas; ahora es tipo observation (solo clic izquierdo, 0,5 s). Cambio en qte/ebl_setup.

[Ultimate v143]
- ENDER BLADE con QTE (mod qte_engine, el jugador se puede mover): 0,5 s antes de cada tajo sale clic izquierdo (0,5 s); si aciertas, ese tajo no te hace dano y salen chispas + sonido de bloqueo (provisional vanilla; PENDIENTE sonido custom dke:fx.ebl.parry en EPB Resources). Con las 3 espadas bloqueadas sale el QTE del hacha (clic izquierdo 0,5 s): el hacha no golpea, sube 6 bloques girando y cae; justo antes de caer, otro clic izquierdo la lanza hacia donde miras y si pasa cerca del dragon le quita 40 HP. Si fallas, cae y se clava sin dano ni explosion. Interruptor $qte dke.compat (1/0). Nuevas: qte/ebl_setup, ebl/q_*, parry_fx, x_*.

[Ultimate v142]
- QTE de la espada: las partes de pulsar W ya no tienen limite de tiempo real: si se acaba el 1,5 s, esa parte vuelve a empezar sola sin castigo (qte/sword_w_retry, sonido grave). Solo se puede fallar el clic izquierdo/derecho. qte/clear corta los reintentos.

[Ultimate v141]
- QTE de la espada: el pulsar rapido es con la W (antes E) y la tecla suelta es clic izquierdo o clic derecho al azar (antes W/A/S/D/espacio). Mismos tiempos (W 1,5 s + clic 1 s + W 1,5 s). Cambio en qte/setup.
