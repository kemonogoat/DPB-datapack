Dragon Prime Battle - Ultimate v192 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v192]
- Intro de Chaos Prison: las llaves aparecen con flash (tick 100), bajan 2 bloques lentamente con un remolino de particulas a su alrededor (101-149, p1s/key_down, key_sw), luego se juntan en el ojo (150-169, key_go) y desaparecen (170, key_end).
  Probar: /function dke:force/cp_intro

[Ultimate v191]
- Intro de Chaos Prison: la estrella, el eco y el ojo tiemblan cada vez mas fuerte antes de chocar (p1s/cpi_shake + shk, ticks 211-232).
- Figura un 25 % mas grande (hexagono de radio 15, centro 1 bloque mas alto; trims y llaves mas grandes, llaves a +-21).
- Al empezar Chaos Prison, explosion de particulas que se alejan: rafagas (p1s/cpx_burst) y anillos que crecen 25 ticks (cpx_tick, cpx_ring; marcador dke.cpx).
  Probar: /function dke:force/cp_intro

[Ultimate v190]
- Intro de Chaos Prison: vuelve la pausa antes de Chaos Prison: al acabar el tema la estrella y el eco se quedan quietos junto al ojo con glow y suena el golpe cp_intro (p1s/cpi_pause, tick 211); 22 ticks despues chocan (orb_go 231, cpi_end 233).
- Figura el doble de grande (hexagono de radio 12; trims y llaves mas grandes; p1s/cf/* regenerado con kit/tools/gen_cpf.py).
  Probar: /function dke:force/cp_intro

[Ultimate v189]
- INTRO NUEVA de Chaos Prison (p1s/s3, 211 ticks desde el golpe al ojo): la estrella y el eco caen del cielo y orbitan en horizontal; figura vertical de particulas (p1s/cf/p0..p9, generada con kit/tools/gen_cpf.py) con 8 trims con glow (spire, wild, tide, rib, ward, flow, silence, eye);
  el ojo sube y baja lento al centro; llave de prueba (arriba) y llave ominosa (abajo) con flash van al ojo (key_*); los trims van al ojo (tr_*) y luego la estrella y el eco (orb_go).
  Tema nuevo dke:music.cp_intro_theme (02_chaos_prison/cp_intro_theme.ogg, fade in) durante la orbita; al chocar suena cp_intro y empieza Chaos Prison con el gateway (cpi_end, gw_tick). Borrados sting, orb_merge, orb_glow, s4, to_s4, eye_up, dsc_end.
  Probar: F3+T y /function dke:force/cp_intro (romper cristales y lanzar la intro)

[Ultimate v188]
- Invocacion: el huevo es ahora el bloque de huevo de dragon (block_display 2,5x, centrado, glow morado; si/eye_on y el resto de si/* buscan block_display).
- Parte 1 del intro theme con fade out de 2 s (intro_p1.ogg).
  Probar: F3+T y /function dke:force/summon_intro
