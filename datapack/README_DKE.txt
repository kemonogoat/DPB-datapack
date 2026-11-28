Dragon Prime Battle - Ultimate v155 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v155]
- Set of Fools, oleadas: los mobs salen de 1 en 1 cada 0,5 s (cola raid/put -> q_tick -> put_now); cada uno con rayo de particulas que cae del cielo y sonido vanilla en capas (sp_fx, sp_tick, sp_hit). Descansos (tambien antes de la oleada 1): bola de fuego de ghast en el centro; al dispararle empieza la siguiente oleada, si no, espera indefinida (fb_*, advancement dke:raid_fb_hit). Tras la oleada 7 los 4 cristales brillan en blanco y la barra los cuenta; sigue el tema de la oleada 7. Al romperlos: outro + cada torre lanza una perla de ender (sprite 2D girando, p1s/pl_*) que flota en el centro y explota con el ojo; se abre un portal morado y el dragon baja por el hasta empezar la Chaos Prison (p1s/s4, gw_*, dsc_*). Torres de Set of Fools cada 17 s ($tcv 340).

[Ultimate v154]
- Set of Fools: musica nueva de la raid. El tema de Set of Fools (p1_pre) suena solo en las oleadas 1-2; al empezar cada oleada 3-7 hay corte directo a su intro y luego su tema en bucle (dke:music.sof_wN_intro / sof_wN); al ganar la raid suena el outro (dke:music.sof_outro) y vuelve p1_pre. Borrada del todo la musica vieja de la raid (raid_intro, temas 4-5 y 6-7, raid_outro y los 112 clips de fade rf_N). Nuevas: music/rm_set, rm_stop; cambiadas rm_adv, rm_set9, p1m_*, raid/next, cleared, victory.

[Ultimate v153]
- ENDER BLADE: el hacha queda clavada con la misma orientacion con que la lanzo el dragon (copia el giro del hacha lanzada; ebl/axe_s, axe_hit). El hacha clavada ahora esta en C (q_axe, q_pen, q_w_ok sin desfase).

[Ultimate v152]
- ENDER BLADE visual: cada espada (3 tajos y el tajo sorpresa) aparece pequena 10 ticks antes y crece girando hasta el corte (ebl/sg_*). El hacha ya no aparece fija: el dragon la lanza en $t 120 y vuela en arco girando de punta a mango hasta caer en 160 (ebl/axe_a, axe_t, ath_one; objetivos dke.ebsx/sy/sz).

[Ultimate v151]
- ENDER BLADE: castigo del hacha. Desde el clic derecho hay 4 s para sacarla (la W se reintenta dentro de ese tiempo; el hacha sigue clavada 7 s esperando el clic). Si no se saca a tiempo, solo a quien hizo clic: pierde la inmunidad, aparece la espada y corta sin poder esquivar ni bloquear (15 de dano) y lo empuja lejos; el hacha desaparece. Nuevas: ebl/q_wtime, q_pen; objetivo dke.ebqw.
