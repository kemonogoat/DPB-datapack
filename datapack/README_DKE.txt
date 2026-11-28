Dragon Prime Battle - Ultimate v148 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v148]
- ENDER BLADE: QTE rehecho. Durante el ataque ya no hay QTE (tajos y hacha normales). El hacha clavada brilla negro/rojo 7 s: acercate (3,5 bloques) y pulsa W 12 veces en 3 s (si se acaba el tiempo se reintenta sola). Desde ahi eres inmune (resistencia 5) hasta fallar o terminar. El hacha sale, sube y cae; en el aire llega un tajo sorpresa (clic izquierdo 0,5 s): bloqueado = la espada sale expulsada y luego puedes lanzar el hacha (40 HP al dragon); fallado = pierdes la inmunidad, 15 de dano y te empuja lejos (cargas de viento), el hacha cae sin poder lanzarla. Nuevas: ebl/q_tick, q_axe, q_engage, q_w_ok, q_w_retry, q_wt, q_chk, q_done, q_s2_ok, x_sq, x_slash, x_cut.

[Ultimate v147]
- ENDER BLADE: el impacto del hacha en el suelo hace un VOLCAN: trozos de end stone/obsidiana/purpur/magma salen disparados ~10 bloques hacia arriba y caen, con lava, llamas de alma, aliento de dragon y humo durante 1 s ($t 160..180, ebl/vol).

[Ultimate v146]
- ENDER BLADE: la espada bloqueada ya no tiembla: tras el choque sale expulsada unos 5 bloques hacia fuera girando en arco y se clava en el suelo con la punta hacia abajo; 2 s despues se deshace (ebl/sb_fly, sb_land, sb_stuck).

[Ultimate v145]
- ENDER BLADE: espada bloqueada = ya no corta (sin estela ni dano); aparece girada, entra, choca con chispas, rebota y tiembla (ebl/blk_l, blk_r, sb_one). Hacha de canto que gira de punta a mango como para clavarse; lanzada va a 6 bloques por tick (antes 1,8) en 3 tramos con comprobacion de golpe (ebl/x_step) y gira una vuelta cada 4 ticks.

[Ultimate v144]
- Arreglo QTE de ENDER BLADE: no aparecia porque reaction_choice exige 2 teclas; ahora es tipo observation (solo clic izquierdo, 0,5 s). Cambio en qte/ebl_setup.
