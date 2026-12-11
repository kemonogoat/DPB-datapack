Dragon Prime Battle - DPB mod 1.0.16 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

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

[DPB mod 1.0.12]
- Intro: los rayos de luz del suelo son rectangulos del mismo ancho de abajo a arriba (antes se estrechaban y parecian rotos).
- NUEVO: las 2 llaves (naranja y celeste) y un cofre de ender aparecen junto al huevo, suben con el y desaparecen en la explosion que rompe el techo.
- NUEVO efecto de cine 3D (rojo, celeste y blanco) en el huevo, las alas, las llaves y el cofre al subir, y en las grietas y trozos del techo de cristal.
- Raid: la chispa del pincho, el rayo que cae y el impacto al aparecer cada mob los dibuja el mod, sin particulas vanilla.
  Probar: /function dke:force/summon_intro y /function dke:force/wave_skip
