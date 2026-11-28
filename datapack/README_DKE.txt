Dragon Prime Battle - Ultimate v153 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v153]
- ENDER BLADE: el hacha queda clavada con la misma orientacion con que la lanzo el dragon (copia el giro del hacha lanzada; ebl/axe_s, axe_hit). El hacha clavada ahora esta en C (q_axe, q_pen, q_w_ok sin desfase).

[Ultimate v152]
- ENDER BLADE visual: cada espada (3 tajos y el tajo sorpresa) aparece pequena 10 ticks antes y crece girando hasta el corte (ebl/sg_*). El hacha ya no aparece fija: el dragon la lanza en $t 120 y vuela en arco girando de punta a mango hasta caer en 160 (ebl/axe_a, axe_t, ath_one; objetivos dke.ebsx/sy/sz).

[Ultimate v151]
- ENDER BLADE: castigo del hacha. Desde el clic derecho hay 4 s para sacarla (la W se reintenta dentro de ese tiempo; el hacha sigue clavada 7 s esperando el clic). Si no se saca a tiempo, solo a quien hizo clic: pierde la inmunidad, aparece la espada y corta sin poder esquivar ni bloquear (15 de dano) y lo empuja lejos; el hacha desaparece. Nuevas: ebl/q_wtime, q_pen; objetivo dke.ebqw.

[Ultimate v150]
- ENDER BLADE: el hacha clavada tiene encima el texto "CLICK DERECHO!" (parpadea rojo/blanco con el brillo) y el QTE de la W empieza con clic derecho en el hacha (antes al acercarse). Nuevas: ebl/q_click, q_rm; texto dke.ebq.txt e interaccion dke.ebq.int enlazados por dke.ebqi.

[Ultimate v149]
- ENDER BLADE: el brillo del hacha clavada alterna rojo/negro cada 4 ticks (antes cada 10), para que se note mas (ebl/q_axe).
