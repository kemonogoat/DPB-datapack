Dragon Prime Battle - Ultimate v227 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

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

[Ultimate v225]
- FIRE BLAZE (Crystal Raid): cada disparo saca una onda expansiva animada (anillo naranja con destellos y chispas, textura propia) en la vara y suelta un casquillo amarillo que sale despedido, cae, rebota en el suelo y desaparece.
- Mod DPB AI 2.2.0 (todos lo instalan; quitar el 2.1.0): /dpbvfx shells <pos> <color> <cantidad> <velocidad> <vida>; textura shockwave (8 fotogramas) para /dpbvfx sprite.
  Probar: /function dke:force/crystal_raid_mob_v {v:0}

[Ultimate v224]
- ARREGLO: sin dragon (por ejemplo tras dke:force/end_reset) el datapack entraba en modo reposo a los 60 s y los blazes/breezes de Crystal Raid y Chimera iban a 1 tick por segundo (parecian lagueados, la esfera de hielo duraba 20 s). Ahora cuentan como pelea.
- ICE BREEZE: alcance maximo 70 bloques; cada tramo del disparo se dibuja con un solo rayo hasta donde impacta o se detiene en la esfera (menos carga).
  Probar: /function dke:force/crystal_raid_mob_v {v:1}

[Ultimate v223]
- CRYSTAL RAID ICE BREEZE: si el disparo no impacta se ve claramente la esfera donde se detiene (destello grande + anillo azul al pararse, orbe azul con nucleo blanco continuo durante 1 s) y de ahi se vuelve a disparar; el rayo dura menos para que se note donde acaba.
  Probar: /function dke:force/crystal_raid_mob_v {v:1}
