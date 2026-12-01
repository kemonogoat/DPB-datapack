Dragon Prime Battle - Ultimate v173 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v173]
- Barra de la raid arreglada: ya no se queda a la mitad (raid/next contaba el total dos veces); el warden/wither cuenta en el total.
- Raid: la oleada 1 empieza sola a los 100 ticks (sin el ojo extra); descansos con ojo solo tras la 3 (paso a la 4) y tras la 5 (paso a la 6).
- RIO: al empezar Set of Fools el agua pasa a lana azul claro como los estanques (isl/rv_l, modo 3); la cascada al vacio se seca sola. Vuelve a ser agua con el pasto.
- Mod BEI DPB 3.1.2-dpb6: el sonic boom hace 50 % de dano SOLO del warden de la raid (tag dke.rbw); los demas wardens son vanilla. Quitado el arreglo del datapack (raid/bw_hit, bw_heal, advancement raid_sboom).
- Particulas moradas de TRU.E (rayas que suben del suelo y las de los cristales) solo con el dragon en Chaos Prison, Prime y Final Roar (true_ending:ambience/a_main, a_main_no_dragon).

[Ultimate v172]
- RIO en la isla jardin: 3 bloques de ancho, cruza toda la isla en una direccion al azar (sin pasar por el pincho, los estanques ni la llegada del puente) y el agua cae al vacio por los dos extremos (isl/rv_*). Se quita en Chaos Prison y vuelve con el pasto. En un mundo ya hecho: /function dke:isl/river_new (o /function dke:isl/reset).
- Set of Fools: las particulas moradas que subian del anillo se cambian por VIENTO: rafagas blancas que giran alrededor del anillo y acaban en un remolino (ring/wind, wg).
- Raid: sin descanso tras las oleadas 1, 2, 3, 4 y 6; descanso con ojo antes de la oleada 1 y tras la 5 (break).
- Aparicion de mobs: la punta del pincho central lanza una particula hasta donde empieza el rayo, y el rayo cae al llegar (raid/so_*).
- Oleada 5: WARDEN quieto en el pincho (glow cian oscuro); se libera al morir el resto, con lentitud II y sonic boom al 50 %. Oleada 7: WITHER quieto encima del pincho (500 HP, velocidad I, glow negro); se libera igual. Al morir sueltan su fragmento de eco / estrella, que sube levitando (raid/bs_*, bw_*).

[Ultimate v171]
- Los shulkers brillantes de Set of Fools pasan a ser el OJO DE ENDER del final (ojo flotante con glow, texto encima; vale golpe o flecha): el del inicio de la pelea (p1s/gate_*) y el de los descansos de la raid (raid/fb_*). Nueva dke:eyeh/make {tg, txt} (ojo + shulker invisible + interaccion + texto); el cuerpo a cuerpo se detecta tambien por la interaccion (attack).

[Ultimate v170]
- Raices de la isla mas grandes: 60 raices de 10..22 bloques, gruesas (2x2) en los primeros 5..8 bloques (isl/roots, rt_go, rt_seg). Para verlas: /function dke:isl/reset.
- Aparicion de mobs de la raid: destello flash donde empieza la linea de particulas (raid/sp_fx) y el mob brilla en blanco 1 s cuando cae el rayo y explotan las particulas (raid/sp_hit).

[Ultimate v169]
- ISLA JARDIN: 12 postes de luz de parque (muro de piedra negra, poste de roble oscuro, 2 faroles colgando y uno arriba) y 10 bancos (2 escaleras de roble + letreros a los lados) dentro de los pilares (isl/deco_new, lp_build, bn0..bn3; marcadores dke.isl.dc). Se quitan en Chaos Prison (deco_clear) y vuelven con el pasto (deco_build).
- Raices colgantes de roble y roble oscuro bajo el borde de la isla, nada sobre la superficie (isl/roots, rt_*). 25 % menos hierba y flores (isl/g_top).
- Mod BEI DPB 3.1.2-dpb5: llegada al End en (180, 110, 0), por encima de los cristales; la plataforma es 4 bloques mas ancha, larga y alta (11x26x11); el pasillo baja con escaleras hasta la isla. El puente y la plataforma viejos se quitan solos.
- Todo sale con /function dke:isl/reset y en la primera entrada al End.
