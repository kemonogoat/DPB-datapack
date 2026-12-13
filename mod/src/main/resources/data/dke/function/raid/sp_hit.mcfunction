# Ultimate v170: impacto del rayo de aparicion: destello, anillo de llamas de alma, chispas y la segunda capa del sonido (trueno, ancla, hechizo, amatista) / ejecutor: marcador dke.rsb en el suelo / forzar: execute at @p summon marker run function dke:raid/sp_hit (v170: el mob que cae brilla en blanco 1 s)
# DPB mod 1.0.12: impacto dibujado por el mod (destello, 2 ondas en el suelo, agujas y fragmentos de luz) en vez de particulas / ejecutor: marcador dke.rsb en el suelo / forzar: execute at @p summon marker run function dke:raid/sp_hit
dpbvfx raid hit ~ ~ ~ c14cff 1
playsound minecraft:entity.lightning_bolt.impact hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1.4 0.15
playsound minecraft:block.respawn_anchor.deplete hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.8 0.8 0.12
playsound minecraft:entity.evoker.cast_spell hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.6 0.6 0.1
playsound minecraft:block.amethyst_block.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.5 0.1
playsound minecraft:item.trident.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 0.6 2 0.05
effect give @n[tag=dke.raider,distance=..5] minecraft:glowing 1 0 true
# DPB mod 1.0: inscripcion pixelada con resplandor en el suelo donde aparece el mob (2,5 s) / ejecutor: marcador dke.rsb en el suelo / forzar: /function dke:force/wave_skip
dpbvfx sigil ~ ~ ~ c14cff 1.6 50
kill @s
