Dragon Prime Battle - Ultimate v230 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v230]
- BLAZE BLAST (explosion): llamitas mas pequenas, humo negro mas grande y pixelado, el doble de rayitas y mas lejos, brasas pixeladas que suben, caen y rebotan en el suelo.
- BLAZE BLAST (proyectil): gota y humo de la estela pixelados (mas estilo vanilla); humo mas grande.
- FIRE BLAZE: al impactar sale tambien una explosion 2D pixelada (estrella amarilla de 8 puntas con rayitas), fija de cara al blaze.
- Mod DPB AI 2.7.0 (todos lo instalan; quitar el 2.6.0).
  Probar: /function dke:force/crystal_raid_mob_v {v:3} y {v:0}

[Ultimate v229]
- BLAZE BLAST: el proyectil es una sola textura de gota (cabeza redonda naranja/amarilla/blanca con punto oscuro y cola afilada), alineada con el movimiento; de frente se ve la cabeza redonda. Humo negro opaco (estela y explosion).
- Explosion de BLAST: las 3 ondas son circulos de linea fina; las llamitas del suelo son 3D (3 planos cruzados como el fuego vanilla).
- FIRE BLAZE: el impacto se abre mas (de frente se ve como una estrella de rayos) y sale 1 bloque delante del pecho.
- Mod DPB AI 2.6.0 (todos lo instalan; quitar el 2.5.0).
  Probar: /function dke:force/crystal_raid_mob_v {v:3} y {v:0}

[Ultimate v228]
- BLAZE BLAST: cada disparo saca un fogonazo 3D de arma en el blaze; el proyectil ya no es una carga ignea: es una bola de fuego por capas (naranja, amarillo, blanco, punto oscuro) con cola de fuego, humo negro y rayitas finas en la estela.
- La explosion en el jugador (5 impactos) ya no usa un creeper: destello blanco, 3 ondas que se abren (blanca, amarilla, naranja), bolitas, humo negro que sube, chispas amarillas y llamitas en el suelo (solo visuales). Dano por franjas parecido al del creeper (40 en el centro, hasta 6 bloques), sin romper bloques.
- Mod DPB AI 2.5.0 (todos lo instalan; quitar el 2.4.0): /dpbvfx muzzle, comet, blastwave; textura flame.
  Probar: /function dke:force/crystal_raid_mob_v {v:3}

[Ultimate v227]
- FIRE BLAZE: el impacto ahora es 3D (rayos amarillos gruesos que se estrechan y se abren en cono desde el pecho hacia el blaze, con rayitas que salen despedidas); se ve desde cualquier lado.
- El rayo de fuego ya no atraviesa al jugador: termina donde impacta (si falla sigue 100 bloques). Tambien en Chimera y en los demas que usan el mismo rayo.
- ICE BREEZE: arreglado: no se veia el rayo del rebote (segundo tramo desde la esfera).
- Mod DPB AI 2.4.0 (todos lo instalan; quitar el 2.3.0): /dpbvfx impact <pos> <color> <tamano> <vida>.
  Probar: /function dke:force/crystal_raid_mob_v {v:0} y {v:1}

[Ultimate v226]
- FIRE BLAZE: al dar al jugador sale un impacto propio (punta con rayos amarillos que se abren hacia atras). ICE BREEZE: al dar sale un copo de nieve azul. Los impactos quedan fijos de cara al blaze, delante del jugador: solo se ven si miras hacia el disparo (no se pegan a la camara).
- ICE BREEZE: al disparar tiene los mismos efectos que el fire blaze pero en azul (onda expansiva, casquillo que rebota, chispas).
- Mod DPB AI 2.3.0 (todos lo instalan; quitar el 2.2.0): /dpbvfx sprite ... modo dir / dir_alpha (plano fijo perpendicular al giro del ejecutor); texturas impact, snowflake, shockwave_ice.
  Probar: /function dke:force/crystal_raid_mob_v {v:0} y {v:1}
