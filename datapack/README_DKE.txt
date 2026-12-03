Dragon Prime Battle - Ultimate v181 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v181]
- Invocacion: parte 1 del intro theme con fade out de 2 s; espiral con 8 brazos y estelas mas largas (sp/*); chispas de end rod en el bloom (fig/b_*);
  dragon un poco mas alto y alas mucho mas anchas (fig/*); el ojo y el dragon suben mas (~24 bloques antes del disparo);
  al explotar, onda expansiva enorme en el aire (anillos blanco/dorado/morado/naranja con destellos, radio 108: si/sw, sw_go, sw/w0..w31).
- La raid empieza nada mas acabar la parte 2, sin espera ni titulos (si/sof, raid/start).
  Probar: /function dke:force/summon_intro

[Ultimate v180]
- INVOCACION NUEVA del dragon (sustituye la animacion del mod BEI y dke:sm/*):
  - 4 perlas de ender planas flotan en el borde del portal; al acercarse a 2 bloques desaparecen con el sonido del ojo de ender (si/pl_*);
  - con las 4: intro theme parte 1 (dke:music.si_p1): espiral hacia el centro (0-2,10 s), ojo de ender que sube con bloom amarillo y morado (2,10 s), se transforma en la silueta del dragon que abre las alas (13 s), al acabar sube al cielo y explota; parte 2 (dke:music.si_p2) y al terminar aparecen los 4 cristales con explosion y empieza la raid sin el ojo del inicio (si/run, draw, fig/*, sp/*, finish, sof);
  - golpear o disparar al ojo salta la animacion.
- Mod BEI DPB 3.1.2-dpb9: sin cristales de invocacion ni respawn con cristales ni campana; /end_island dpb_summon crea pilares, cristales y dragon al instante.
  Probar: acercarse a las 4 perlas, o /function dke:force/summon_intro (perlas: dke:force/summon_pearls).

[Ultimate v179]
- Intro de Chaos Prison rehecha:
  - sin warden ni wither (borrados p1s/mb_*, ex_*, dsc_start, listen, roar);
  - el fragmento de eco y la estrella de la raid se quedan flotando en el cielo (raid/bs_rtick); al golpear el ojo caen (p1s/rl_take, rl_fall, rl_fx) y orbitan el ojo en espiral;
  - al fundirse los 3 se abre un gateway en el medio y el dragon sale de ahi: empieza la Chaos Prison sin la bajada (p1s/to_s4, s4, dsc_end).
  Probar: /function dke:force/wave_skip hasta romper los cristales y golpear el ojo.

[Ultimate v178]
- Invocacion de cristales: la espiral del centro es una GALAXIA de dust de colores (nucleo blanco-amarillo, rosa, morado, azul y cian en el borde) con polvo de estrellas disperso (sm/arm_p, spiral, on, end).

[Ultimate v177]
- Animacion de invocacion de los cristales (mod BEI DPB 3.1.2-dpb8 llama a dke:sm/next, sm/on, sm/end en cada pilar):
  - el centro dispara una perla de ender con estela de end rod hacia cada cristal que va a aparecer (sm/pearl, p_tick, p_hit);
  - la ultima torre activa traza una linea de particulas hasta la siguiente (sm/line, ln);
  - espiral en el centro con un brazo por torre activa, solo durante la animacion (sm/spiral, arm).
  Probar: invocar al dragon con los 4 cristales del portal (o /end_island reset y volver a invocar).
