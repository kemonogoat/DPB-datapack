Dragon Prime Battle - DPB mod 1.0.17 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[DPB mod 1.0.17]
- DEATHSTRIKE: antes de cada pasada se dibuja en el suelo y el relieve la ruta completa; las rutas son simetricas y al azar (8 patrones), nunca tocan las torres, el laser va algo mas lento y borra la marca al pasar.
- Laser de barrido de las torres y del dragon: laser propio morado con impacto pixelado en el suelo.
- Los laseres (DEATHSTRIKE, barrido y Ghast mina) se desvanecen al salir de la isla.
- Sculk de las torres: la marca se dibuja en el suelo, sale antes y dispara un laser hacia arriba con ondas de Warden que suben a la vez.
- Liberacion de la Chaos Prison: rehecha sin particulas, con la misma duracion: cargan las llaves, dos tajos en X, la jaula revienta y salen 2 ondas.
  Probar: /dpb attack deathstrike, ghastmine, cp/t15, cp/t17, cp/t31, cp/a23 y /dpb skip chaos

[DPB mod 1.0.16]
- NUEVO ataque de Prime: MEGADIVE (id 38). Sube muy alto, marca el suelo 2 s y cae en vertical con barrera del sonido, onda expansiva, explosion y temblor.
- Dives normales y pasadas en picado: antes ganan mucha mas altura. Dash: vuelve a sonar y lleva un disco de barrera del sonido delante.
- EYE DASH: junta energia en la rueda, corre al doble, deja fuego morado, no se para al golpear y solo se parte al chocar con un bloque (tambien la furiosa).
- VIRTUE: ondas del mod paralelas al plano del ojo. Cables entre tridentes mas finos. El dragon escupe atomos en vez de bolas de fuego.
- Ghast mina: aura fluida. Discos: llamas y linea del suelo dibujadas por el mod.
- Agujero negro: mas grande, atrae desde 30 bloques, tarda 1,5 s mas en formarse, ondas hacia dentro en el suelo y persigue a 1 bloque/s.
  Probar: /dpb attack megadive, eye_dash, furious_eye_dash, virtue_h, towertrident, obsidian_disk, furious_disk, ghastmine, blackhole, cp/a2

[DPB mod 1.0.15]
- La lava morada es ahora Dragon Blood: fluido con las reglas de la lava vanilla y cubo propio (Dragon Blood Bucket, pestana Herramientas).
- Arreglado el corte de la lava en las pendientes de las grietas: cae en cascada sin huecos.
- Llamaradas al azar en las grietas durante la raid: verticales, de una grieta a otra y a lo largo de la misma. Prenden 4 s.
  Probar: /dpb skip wave hasta la oleada 6 o 7; /give @s dpb:dragon_blood_bucket

[DPB mod 1.0.14]
- VIRTUE-V sin amagos: la figura no se teletransporta y el beacon sale recto hacia el jugador, con su pilar de luz.
- VIRTUE-H: la mitad de las veces la figura sale mas alta y apunta 4 bloques por detras del jugador.
- Eliminado el ataque de torre t18 (5 puntos sculk que seguian al jugador): aun salia en la primera ronda.
- Musica: ya no se queda muda si se para y relanza en el mismo tick, y si un tiron la corta vuelve sola en 1 s.
- Invocacion de Prime sin terremoto ni grietas.
- Raid: el anillo de la fuente no se rehace; se rompe oleada a oleada y se llena de lava morada.
  Probar: /function dke:force/virtue_v, /function dke:force/virtue_h, /dpb skip monologue y /dpb skip wave

[DPB mod 1.0.13]
- Intro: la onda expansiva suelta un impacto hacia abajo: chorros y fragmentos de luz que caen y estallan contra el suelo, y 3 anillos de choque que bajan (solo visual, sin dano).
- NUEVO en la raid: el cofre de ender de la intro vuela como un hada por toda la isla. Al empezar cada oleada frena, se abre y de dentro salen las chispas que invocan a los mobs (ya no salen del pincho). Los mobs aparecen en los mismos sitios; el primero de cada oleada sale 0,5 s mas tarde, cuando la tapa ya esta abierta.
- Al acabar la raid el cofre tiembla y se rompe.
  Probar: /function dke:force/summon_intro, /function dke:force/wave_skip (oleadas) y /function dke:force/raid_skip (muerte del cofre)
