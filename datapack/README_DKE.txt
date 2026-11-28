Dragon Prime Battle - Ultimate v154 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v154]
- Set of Fools: musica nueva de la raid. El tema de Set of Fools (p1_pre) suena solo en las oleadas 1-2; al empezar cada oleada 3-7 hay corte directo a su intro y luego su tema en bucle (dke:music.sof_wN_intro / sof_wN); al ganar la raid suena el outro (dke:music.sof_outro) y vuelve p1_pre. Borrada del todo la musica vieja de la raid (raid_intro, temas 4-5 y 6-7, raid_outro y los 112 clips de fade rf_N). Nuevas: music/rm_set, rm_stop; cambiadas rm_adv, rm_set9, p1m_*, raid/next, cleared, victory.

[Ultimate v153]
- ENDER BLADE: el hacha queda clavada con la misma orientacion con que la lanzo el dragon (copia el giro del hacha lanzada; ebl/axe_s, axe_hit). El hacha clavada ahora esta en C (q_axe, q_pen, q_w_ok sin desfase).

[Ultimate v152]
- ENDER BLADE visual: cada espada (3 tajos y el tajo sorpresa) aparece pequena 10 ticks antes y crece girando hasta el corte (ebl/sg_*). El hacha ya no aparece fija: el dragon la lanza en $t 120 y vuela en arco girando de punta a mango hasta caer en 160 (ebl/axe_a, axe_t, ath_one; objetivos dke.ebsx/sy/sz).

[Ultimate v151]
- ENDER BLADE: castigo del hacha. Desde el clic derecho hay 4 s para sacarla (la W se reintenta dentro de ese tiempo; el hacha sigue clavada 7 s esperando el clic). Si no se saca a tiempo, solo a quien hizo clic: pierde la inmunidad, aparece la espada y corta sin poder esquivar ni bloquear (15 de dano) y lo empuja lejos; el hacha desaparece. Nuevas: ebl/q_wtime, q_pen; objetivo dke.ebqw.

[Ultimate v150]
- ENDER BLADE: el hacha clavada tiene encima el texto "CLICK DERECHO!" (parpadea rojo/blanco con el brillo) y el QTE de la W empieza con clic derecho en el hacha (antes al acercarse). Nuevas: ebl/q_click, q_rm; texto dke.ebq.txt e interaccion dke.ebq.int enlazados por dke.ebqi.
