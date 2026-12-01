Dragon Prime Battle - Ultimate v175 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v175]
- Warden de la raid arreglado: ya ataca (antes se le cambiaban datos cada segundo y perdia al objetivo; ahora enfado y espera de excavar cada 50 s, raid/bw_anger). Al acabar los mobs de la oleada 5 baja al suelo junto al pincho y se libera (raid/bs_free).
- Ghasts y blazes de la raid: 200 de vida (raid/lift) y disparan el doble: bola de fuego extra por script (ghast cada 60 ticks, blaze rafaga de 3 cada 100) hacia el jugador mas cercano a 64 bloques (raid/hs_*).
- Cristales de las torres de Set of Fools dentro de una jaula de obsidiana desde el inicio de la raid; al liberarse el wither (oleada 7) se quita y los cristales se pueden romper (raid/cg_on, cg_off, $cv dke.raid).

[Ultimate v174]
- El warden de la raid ya no se mete bajo tierra para desaparecer (raid/bw_anger renueva dig_cooldown cada segundo).
- Sin barra de vida de las oleadas (dke:raid oculta en la raid y al final de Set of Fools).
- Una sola barra en Set of Fools: cuenta las torres activas (cristales, 4) y baja al destruirlas (compat/phase_bar, phase_apply).
- Estanques y rio: el agua pasa a cristal tintado azul en vez de lana azul claro (isl/sof, isl/rv_l; tags isl_soil/isl_rvok/isl_rvclr).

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
