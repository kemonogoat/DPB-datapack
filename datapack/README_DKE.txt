Dragon Prime Battle - Ultimate v132 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v132]
- NUEVO SOUL DRILL (id 31, dke:sd/*, interruptor $p2sd, forzar dke:force/soul_drill): el dragon lanza una piramide invertida de 7 filas (silueta de 78 bloques sueltos de obsidiana; filas alternan giro horario/antihorario), vuela sobre el jugador y cae recto; el suelo se vuelve obsidiana y taladra 20 s sin quitar bloques (sonido de taladro). Grietas de obsidiana hacia el jugador que lanzan fuego; cada 3 bloques un rayo de gateway (20 de dano + quema). Lanza bloques de obsidiana (5 de dano). Fin anticipado: dke:sd/stop (para el QTE).

[Ultimate v131]
- Minas (Mines Blaze y FURIOUS BLAST): el magic fire de la explosion ahora es un circulo de radio 3 (cr/mn_fire_c) en vez del cuadrado 5x5 (Chimera Blaze sin cambios). FURIOUS BLAST: grietas de obsidiana mas grandes (12x12, brazos anchos) y una grieta fina de magic fire encima de la mitad de los brazos (fbl/blk_*f; se mantiene y se apaga al encogerse).

[Ultimate v130]
- FURIOUS BLAST: el suelo ahora es un impacto agrietado de 8x8 (centro irregular y brazos quebrados de obsidiana, 4 formas al azar: fbl/sh_1..4, grietas fbl/ck_N_*). En la ultima explosion las minas vuelan 200% mas lejos (18/27/36 bloques).

[Ultimate v129]
- NUEVO FURIOUS BLAST (id 30, dke:fbl/*, interruptor $p2fbl, forzar dke:force/furious_blast): BLAST original ($fur dke.lzr=1) y en cada impacto el suelo se vuelve obsidiana/obsidiana llorosa (radio 3,5) con grietas moradas; quemadura de 5 cada 1 s al pisarla; dura 7 s y se encoge rapido de fuera adentro. Cada impacto lanza 5 minas que vuelan y al caer se vuelven minas de Mines Blaze (dke.cr.mn, 30 s, mismo dano).

[Ultimate v128]
- UGLY IMPACT: onda expansiva rosa mas pequena y suave: 20 fotogramas, radio 0,5 a 10 (= area de aviso) (ui/wave, ui/wf_1..20). Las espadas hacen dano (30, radio 3) durante todo el giro hacia el impacto (t=11..50), no solo al final.
