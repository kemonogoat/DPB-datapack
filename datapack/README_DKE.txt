Dragon Prime Battle - Ultimate v217 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v217]
- CHIMERA BLAZE con IA propia: mod nuevo DPB AI (dpb_ai-1.21.1-1.0.0.jar en mods/). El datapack ya no la mueve con tp: el mod la hace volar con inercia y giros suaves alrededor del jugador objetivo (caja +-70, Y 60-110, atraviesa bloques), mirando al jugador o al punto bloqueado. Intro: baja despacio (goto); pausa del 25 %: flota quieta (hover). Los cambios de velocidad (x0.5/x2/x3/x4) se pasan al mod. Ordenes: /function dke:cb/ai {c:"roam|hover|off|goto x y z vel|speed m"}. Sin el mod, Chimera se queda quieta.
  Probar: /function dke:force/chimera_blaze

[Ultimate v216]
- NUEVO FURIOUS EYE DASH (Prime, id 36): como EYE DASH pero con obsidiana llorosa. Al rodar deja un rastro de magma de 1 bloque (20 s); al pisarlo sale una columna de fuego al cielo (20 de dano + ceguera + veneno, 1 s de espera por jugador). Choques: 1o explosion de creeper, 2o de creeper cargado (frena, salta 10 bloques, rebota y vuelve a cargar); 3o mini volcan con 3 cargas magicas y se rompe. No se divide.
  Probar: /function dke:force/furious_eye_dash

[Ultimate v215]
- EYE DASH: los 2 ojos que suelta la rueda rota salen mas separados (0.7 por tick, unos 14 bloques a cada lado). Quitada la ruta de particulas del suelo (queda la marca roja sobre el jugador).
  Probar: /function dke:force/eye_dash

[Ultimate v214]
- EYE DASH: rueda de 4 bloques de ancho (las hijas 3 y 1). Al chocar, la rueda se rompe y suelta 2 ojos de ender hacia los lados; cada ojo rebota y forma su rueda (75 % y luego 25 %) con la misma animacion de los 4 cuadrados, y despues carga y marca.
  Probar: /function dke:force/eye_dash

[Ultimate v213]
- EYE DASH estilo spin dash de Sonic Adventure: el ojo cae donde el jugador y ya no avanza (rebotes solo hacia arriba). Mientras carga, la obsidiana brilla cambiando de color (arcoiris), particulas que vuelan hacia la rueda (mas al final) y polvo y chispas detras. La rueda choca tambien con jugadores en creativo (se parte igual).
  Probar: /function dke:force/eye_dash
