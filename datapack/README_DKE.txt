Dragon Prime Battle - Ultimate v139 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v139]
- PRUEBA QTE (mod qte_engine): /function dke:qte/test_sword. Una espada de diamante cae 4 bloques delante, se clava en el suelo (temblor, polvo, sonido). Clic derecho en ella: QTE "mash" de la tecla E (12 pulsaciones en 3 s). Exito: sale del suelo y la recibes; fallo: sigue clavada y puedes reintentar a los 2 s. Funciones dke:qte/* (los comandos qte van en macros: sin el mod el datapack carga igual). Borrar: /function dke:qte/clear.

[Ultimate v138]
- ender_attacks juntado dentro de dke: ENDER GRID, BILINEAR y TRILINEAR BOUNCING ahora son dke:grid/*, dke:bilinear/*, dke:trilinear/* (ganchos sustituidos por llamadas directas a dke:hc/on_*; carpeta ender_attacks borrada).
- Encendido al entrar al End: el datapack no hace nada hasta que un jugador entra por primera vez al End (dke:gate/tick, $on dke.gate; a mano: dke:gate/on / gate/off). Modo reposo: tras 60 s sin pelea, los efectos sobrantes de los ataques corren 1 vez por segundo.
- Optimizacion: limit=1 en 1494 comprobaciones "if/unless entity"; f1/tick busca el dragon 1 vez por tick.
- Arreglos: tag dke:unstable ya carga (sin bloques de versiones nuevas); SOUL DRILL usa $usdr (compartia $usd con SUPER DIVE); borrada true_ending:other/kill_dragon_play_music (sin uso, sonido inexistente).

[Ultimate v137]
- ARREGLO SOUL DRILL: sd/orb_fly no cargaba (selector mal escrito en la linea 6), por eso el taladro no aparecia al forzarlo.

[Ultimate v136]
- SOUL DRILL: solo la punta brilla; se hunde 14 bloques en los 20 s hasta desaparecer (propulsor hasta los 13 s). Nueva apertura: el dragon dispara una esfera al punto del taladro (sd/orb_fly), los bloques llegan desde 24 bloques afuera y se juntan en la esfera (sd/form, form_push), destello y cae.

[Ultimate v135]
- SOUL DRILL visual: punta y fila baja brillan y la piramide se calienta (pasa a llorosa fila a fila, sd/heat); espiral y silbido al caer (sd/sp_*); anillo giratorio en la punta y temblor de trozos de end stone (sd/rg_*, quake); chispa delante de la grieta y grieta que se oscurece (sd/spark); anillo de fuego de alma y onda en cada rayo (sd/gw_ring); bloques lanzados giran con humo y dejan un trozo (sd/ch_tick); pulso de potencia cada 3 s (sd/pulse); final con bloques despedidos en espiral (sd/x_tick); sonidos propios dke:fx.sd.drill y fx.sd.pulse.
