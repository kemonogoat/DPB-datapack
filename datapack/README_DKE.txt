Dragon Prime Battle - Ultimate v211 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v211]
- NUEVO EYE DASH (Prime, id 35, dke:edh/*): el dragon suelta un ojo de ender plano que cae y rebota 2 veces; al pararse junta 4 cuadrados de obsidiana (5x5, 3 de ancho, en vertical) en una rueda. Suena spindash charging y la rueda gira cada vez mas rapido: 2 s marca al jugador (ruta roja), luego la ruta queda fija (morada) y al acabar el sonido sale a 20 bloques/s (spindash shot). Atraviesa torres; sin suelo cae al vacio. Si choca: 30 de dano y se parte en 2 ruedas al 75 % (20), que se parten en 2 al 25 % (10): hasta 7 ruedas, todas cargan y marcan igual.
  Sonidos nuevos en EPB Resources: dke:fx.edh.charge, dke:fx.edh.shot. Probar: /function dke:force/eye_dash

[Ultimate v210]
- REGENERACION DEL TERRENO en Chaos Prison y Prime (dke:rg/*): al empezar (tras la isla yerma) se copia la arena (x/z -96..95, y 40..127) a x 416..607 del End. Si explota un cristal del End (radio 8) o una TNT real (radio 6), los bloques rotos vuelven 20 s despues desde la copia. Al morir el dragon, al empezar Set of Fools o al desinstalar se regenera lo pendiente y se borra la copia (dke:rg/clean).
  Probar: /function dke:p2/skip (o empezar Chaos Prison), esperar 2-3 s y /function dke:force/regen_tnt

[Ultimate v209]
- Arreglo: fdr/boom (FURIOUS DRILL), cpn/jk_boom (a25 bebe jinete) y f1/tnt_boom (TNT) no cargaban: 'damage @a[...]' solo acepta un objetivo. Ahora 'execute as @a[...] run damage @s'.
  Probar: /reload y /function dke:force/furious_drill, /function dke:force/cp/a25

[Ultimate v208]
- FURIOUS DISK: las lineas solo aparecen cuando los 3 discos estan cortando su torre a la vez; el disco que llega antes ya corta (chispas y sierra) mientras espera a los otros (fdk/wait_cut).
  Probar: /function dke:force/furious_disk

[Ultimate v207]
- OBSIDIAN DISK: +20 % de velocidad (10.8 / 21.6 bloques/s) y +10 % de tamano (9.6 bloques).
- NUEVO FURIOUS DISK (dke:fdk/*, id 34 en Prime, $p2fdk dke.compat): 3 discos, uno en cada punta del triangulo de torres; si alguien cruza una de las 3 lineas se mueven los 3 a la torre siguiente (nunca 2 en la misma), 3 saltos, dano 40. Al terminar (o a los 30 s sin cruce) estallan en bloques de magma que caen en parabola: quitan el bloque del suelo y dejan lava; el bloque vuelve a los 20 s (guardado en y=2 de su columna, fdk/m_hole, rb_tick).
  Probar: /function dke:force/furious_disk y /function dke:force/obsidian_disk
