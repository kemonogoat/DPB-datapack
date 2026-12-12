# Ultimate v99: efecto CHAOS PRISON "sonic_hit": salida del sonic boom (solo particulas, el sonido ya lo pone sfx/sb2). Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: origen del rayo. Forzar: /function dke:fx/cp/sonic_hit
particle minecraft:sculk_charge_pop ~ ~ ~ 0.4 0.4 0.4 0.05 6 force @a[distance=..96]
particle minecraft:sonic_boom ~ ~ ~ 0 0 0 0 1 force @a[distance=..96]
