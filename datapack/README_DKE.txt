Dragon Prime Battle - Ultimate v219 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v219]
- CHIMERA BLAZE: el modelo baja 2.5 bloques para que las alas y los ataques salgan del cuerpo.
  Probar: /function dke:force/chimera_blaze

[Ultimate v218]
- CHIMERA BLAZE x3: escala 6 (hitbox incluida, ~11 bloques), blaze invisible con el modelo nuevo (wildfire de kit/texturas: cuerpo + 4 escudos que giran; EPB Resources, feather 4220003/4220004). El brillo de color de los ataques pasa al modelo. Alas x3 con aleteo amplio (sube casi vertical, baja de golpe, se recoloca) y cada golpe empuja el cuerpo hacia arriba. Mod DPB AI 1.1.0 (comando impulse); quitar el jar 1.0.0.
  Probar: /function dke:force/chimera_blaze

[Ultimate v217]
- CHIMERA BLAZE con IA propia: mod nuevo DPB AI (dpb_ai-1.21.1-1.0.0.jar en mods/). El datapack ya no la mueve con tp: el mod la hace volar con inercia y giros suaves alrededor del jugador objetivo (caja +-70, Y 60-110, atraviesa bloques), mirando al jugador o al punto bloqueado. Intro: baja despacio (goto); pausa del 25 %: flota quieta (hover). Los cambios de velocidad (x0.5/x2/x3/x4) se pasan al mod. Ordenes: /function dke:cb/ai {c:"roam|hover|off|goto x y z vel|speed m"}. Sin el mod, Chimera se queda quieta.
  Probar: /function dke:force/chimera_blaze

[Ultimate v216]
- NUEVO FURIOUS EYE DASH (Prime, id 36): como EYE DASH pero con obsidiana llorosa. Al rodar deja un rastro de magma de 1 bloque (20 s); al pisarlo sale una columna de fuego al cielo (20 de dano + ceguera + veneno, 1 s de espera por jugador). Choques: 1o explosion de creeper, 2o de creeper cargado (frena, salta 10 bloques, rebota y vuelve a cargar); 3o mini volcan con 3 cargas magicas y se rompe. No se divide.
  Probar: /function dke:force/furious_eye_dash

[Ultimate v215]
- EYE DASH: los 2 ojos que suelta la rueda rota salen mas separados (0.7 por tick, unos 14 bloques a cada lado). Quitada la ruta de particulas del suelo (queda la marca roja sobre el jugador).
  Probar: /function dke:force/eye_dash
