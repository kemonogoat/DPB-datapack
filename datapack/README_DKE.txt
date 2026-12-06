Dragon Prime Battle - Ultimate v214 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v214]
- EYE DASH: rueda de 4 bloques de ancho (las hijas 3 y 1). Al chocar, la rueda se rompe y suelta 2 ojos de ender hacia los lados; cada ojo rebota y forma su rueda (75 % y luego 25 %) con la misma animacion de los 4 cuadrados, y despues carga y marca.
  Probar: /function dke:force/eye_dash

[Ultimate v213]
- EYE DASH estilo spin dash de Sonic Adventure: el ojo cae donde el jugador y ya no avanza (rebotes solo hacia arriba). Mientras carga, la obsidiana brilla cambiando de color (arcoiris), particulas que vuelan hacia la rueda (mas al final) y polvo y chispas detras. La rueda choca tambien con jugadores en creativo (se parte igual).
  Probar: /function dke:force/eye_dash

[Ultimate v212]
- EYE DASH arreglado: ya no desaparece al forzarlo fuera de Prime (solo se limpia si no hay dragon). El ojo se lanza hacia el jugador mas cercano en parabola y cae bajo el (edh/e_sim); tras cada rebote frena mas (35 %) para quedarse cerca. Apunta y marca tambien a jugadores en creativo (el dano no les afecta).
  Probar: /function dke:force/eye_dash

[Ultimate v211]
- NUEVO EYE DASH (Prime, id 35, dke:edh/*): el dragon suelta un ojo de ender plano que cae y rebota 2 veces; al pararse junta 4 cuadrados de obsidiana (5x5, 3 de ancho, en vertical) en una rueda. Suena spindash charging y la rueda gira cada vez mas rapido: 2 s marca al jugador (ruta roja), luego la ruta queda fija (morada) y al acabar el sonido sale a 20 bloques/s (spindash shot). Atraviesa torres; sin suelo cae al vacio. Si choca: 30 de dano y se parte en 2 ruedas al 75 % (20), que se parten en 2 al 25 % (10): hasta 7 ruedas, todas cargan y marcan igual.
  Sonidos nuevos en EPB Resources: dke:fx.edh.charge, dke:fx.edh.shot. Probar: /function dke:force/eye_dash

[Ultimate v210]
- REGENERACION DEL TERRENO en Chaos Prison y Prime (dke:rg/*): al empezar (tras la isla yerma) se copia la arena (x/z -96..95, y 40..127) a x 416..607 del End. Si explota un cristal del End (radio 8) o una TNT real (radio 6), los bloques rotos vuelven 20 s despues desde la copia. Al morir el dragon, al empezar Set of Fools o al desinstalar se regenera lo pendiente y se borra la copia (dke:rg/clean).
  Probar: /function dke:p2/skip (o empezar Chaos Prison), esperar 2-3 s y /function dke:force/regen_tnt
