Dragon Prime Battle - DPB mod 1.0.10 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[DPB mod 1.0.10]
- Intro: los dragones de luz duran 3,5 s (antes 2,1); la musica entra 1,4 s despues y todo lo demas sigue en sus golpes.
- La luz bajo el huevo sale con el huevo y ya no es una V: resplandor magenta con haces suaves y rayos que parpadean.
- Las 2 esferas caen casi 2 s mas tarde y sin estela.
- NUEVO techo de cristal: al explotar el huevo en el cielo se agrieta, se rompe y los trozos caen girando y se hacen anicos en el suelo (solo visual).
  Probar: /function dke:force/summon_intro

[DPB mod 1.0.9]
- Intro de la invocacion: 2 dragones de luz, uno a cada lado, brotan del suelo, se forman y vuelan al centro (sustituyen a la espiral de particulas; misma duracion).
- El huevo levita sobre una V magenta con rayos de luz; 2 esferas caen en espiral, lo orbitan y de ellas nacen las alas.
- Alas nuevas de plumas dibujadas por fotogramas: climax con venas magenta, bordes cian y amarillo y haces de luz; gran aletazo al subir.
- Onda de la explosion con mas colores y sonidos vanilla por capas en toda la intro (si/snd).
  Probar: /function dke:force/summon_intro

[Ultimate v235]
- LIFE STEAL: cada robo de vida hace 1 de dano al jugador (player_attack); la particula es un corazon pixelado con un orbe rojo dentro que deja una estela de corazones que se apagan.
- FIRE BLAZE: el aura de fuego sigue desde la recarga hasta que deja de disparar (se apaga tras el ultimo disparo).
- Mod DPB AI 3.2.0 (texturas ls_heart, ls_orb; todos lo instalan; quitar el 3.1.0).
  Probar: /function dke:force/crystal_raid_mob_v {v:7} y {v:0}

[Ultimate v234]
- Blazes sin el humo vanilla (lo quita el mod, en el cliente).
- FIRE BLAZE: aura de fuego ovalada y animada (sin pixelar) mientras recarga (5 s).
- SONIC BREEZE: proyectil = bola cian pixelada + linea blanca + ondas sculk que se desvanecen; disparo e impacto = estrella cian de puntas + ondas + rayitas.
- ICE BREEZE: nevada suave (bolitas redondas sin pixelar) que cae debajo de el; la nieve de la estela tambien es suave.
- Mod DPB AI 3.1.0 (todos lo instalan; quitar el 3.0.0).
  Probar: /function dke:force/crystal_raid_mob_v {v:0}, {v:4} y {v:1}

[Ultimate v233]
- BLAZE BLAST: cola de la gota el doble de larga; 6 ondas cuadradas en la explosion (antes 3).
- FIRE BLAZE: arreglo: el rayo acababa en los pies y no aplicaba el golpe ni el impacto (cr/ray llamaba a ray_end 0,9 mas abajo); ahora acaba en el pecho con impacto 3D + estrella 2D.
- ICE BREEZE: bolitas de nieve pixeladas que caen despacio de la estela del disparo (/dpbvfx snowto).
- Mod DPB AI 3.0.0 (todos lo instalan; quitar el 2.9.0).
  Probar: /function dke:force/crystal_raid_mob_v {v:3}, {v:0} y {v:1}
