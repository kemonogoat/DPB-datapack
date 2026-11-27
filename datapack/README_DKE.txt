DKE + True Ending + Ender Attacks - Ultimate v115 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v115]
- REAPER mejorado (dke:rpr/*, colores en rpr/colors, rojo sangre y negro):
  - Marca: guadana de dust girando sobre el jugador, anillo que se cierra bajo el (llega al centro en el disparo), calavera que late y latidos fx.rpr.mark que se aceleran.
  - Rayo: carga en la boca del dragon (convergencia + destello, fx.rpr.charge); el rayo lleva nucleo blanco y espiral negra y se desvanece; fx.rpr.beam.
  - Tajos: estela por fotogramas (reusa ebl/tr_*) en rojo/negro; el ultimo tajo dibuja los dos lados y suelta una explosion de almas (rpr/reap, fx.rpr.reap). Sonidos fx.rpr.slash + fx.ebl.swing.
  - Sonidos vanilla trabajados en assets/dke/sounds/fx/rpr/ (3 variantes). Se mantienen los originales.

[Ultimate v114]
- GRAVITY-SHOCK: cuando el jugador lanzado vuelve a tocar el suelo sale una onda expansiva SOLO visual (radio 1,5 a 8, 8 fotogramas), flash, polvo de end stone, estrellas y sonido fx.gs.land (3 variantes). Una vez por jugador (gsh/land).

[Ultimate v113]
- GRAVITY-SHOCK mejorado (dke:gsh/*, colores en gsh/colors):
  - Dive: estelas y anillo de aviso de DIVE COMBO en cian/morado. Impacto (gsh/fx_impact): flash, fx.gs.shock, anillos de end_rod que salen hacia el cielo, onda animada y rayo de gateway.
  - Levitacion: cada jugador lanzado tiene sonido fx.gs.lift, anillo en los pies, columna de particulas y un rayo de gateway bajo el.
  - 10 rocas de end stone (brillo cian) se levantan, flotan girando durante el ataque y al final caen con magic fire.
  - Ojos: el cristal se carga 10 ticks antes (particulas + destello + fx.gs.eye); el ojo deja estela y explota con color.
  - Sonidos en assets/dke/sounds/fx/gs/ (3 variantes cada uno).

[Ultimate v112]
- DIVE COMBO: en cada impacto sale el rayo de luz de un end_gateway recien creado (como los atajos del End), que va bajando durante 5 s. El gateway se pone enterrado 2 bloques bajo el impacto (nadie lo toca) y a los 100 ticks se devuelve el bloque original, guardado en un hueco del vacio (x 0..15, y 2, z 0). dvx/gw_start, gw_place, gws, gw_end.

[Ultimate v111]
- DIVE COMBO: +5 bloques de end stone por impacto que apenas se alejan (caen a 1-2 bloques del centro, dvx/deb_near), tambien con magic fire.
- Onda de impacto animada (dvx/wave_0..15, 1 fotograma por tick, radio 1,5 a 16): anillo de dust que sigue el relieve, estela hacia dentro (2 anillos mas tenues) y estrellas blancas wax_off. Colores wc/wt en dvx/colors.
