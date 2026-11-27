Dragon Prime Battle - Ultimate v136 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v136]
- SOUL DRILL: solo la punta brilla; se hunde 14 bloques en los 20 s hasta desaparecer (propulsor hasta los 13 s). Nueva apertura: el dragon dispara una esfera al punto del taladro (sd/orb_fly), los bloques llegan desde 24 bloques afuera y se juntan en la esfera (sd/form, form_push), destello y cae.

[Ultimate v135]
- SOUL DRILL visual: punta y fila baja brillan y la piramide se calienta (pasa a llorosa fila a fila, sd/heat); espiral y silbido al caer (sd/sp_*); anillo giratorio en la punta y temblor de trozos de end stone (sd/rg_*, quake); chispa delante de la grieta y grieta que se oscurece (sd/spark); anillo de fuego de alma y onda en cada rayo (sd/gw_ring); bloques lanzados giran con humo y dejan un trozo (sd/ch_tick); pulso de potencia cada 3 s (sd/pulse); final con bloques despedidos en espiral (sd/x_tick); sonidos propios dke:fx.sd.drill y fx.sd.pulse.

[Ultimate v134]
- SOUL DRILL: la mitad de grietas (una cada 4 s como pronto) y cada grieta llega hasta donde estaba el jugador al salir y 15 bloques mas (sd/k_len, marcador dke.sd.pt; tope 80).

[Ultimate v133]
- SOUL DRILL: taladro x2 (base 13x13, bloques 1,5; giro por fotogramas sd/b/<id>), cae y taladra inclinado a 75 grados desde el lado del dragon, propulsor de particulas moradas en la base (sd/jet). Grietas rectas hacia donde estaba el jugador (no lo persiguen), 1 bloque por tick y alcance 40; rayos de gateway propios con 48 huecos (sd/gw_*). Obsidiana del impacto radio 4.

[Ultimate v132]
- NUEVO SOUL DRILL (id 31, dke:sd/*, interruptor $p2sd, forzar dke:force/soul_drill): el dragon lanza una piramide invertida de 7 filas (silueta de 78 bloques sueltos de obsidiana; filas alternan giro horario/antihorario), vuela sobre el jugador y cae recto; el suelo se vuelve obsidiana y taladra 20 s sin quitar bloques (sonido de taladro). Grietas de obsidiana hacia el jugador que lanzan fuego; cada 3 bloques un rayo de gateway (20 de dano + quema). Lanza bloques de obsidiana (5 de dano). Fin anticipado: dke:sd/stop (para el QTE).
