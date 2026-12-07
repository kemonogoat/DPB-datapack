# Ultimate v170: impacto del rayo de aparicion: destello, anillo de llamas de alma, chispas y la segunda capa del sonido (trueno, ancla, hechizo, amatista) / ejecutor: marcador dke.rsb en el suelo / forzar: execute at @p summon marker run function dke:raid/sp_hit (v170: el mob que cae brilla en blanco 1 s)
particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..160]
particle minecraft:explosion ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..160]
particle minecraft:soul_fire_flame ~ ~0.2 ~ 0.9 0.05 0.9 0.06 30 force @a[distance=..160]
particle minecraft:reverse_portal ~ ~0.5 ~ 0.4 0.2 0.4 0.7 50 force @a[distance=..160]
particle minecraft:end_rod ~ ~0.5 ~ 0 0 0 0.25 20 force @a[distance=..160]
particle minecraft:dust{color:[0.75,0.25,1.0],scale:2.2} ~ ~0.3 ~ 1.2 0.05 1.2 0 30 force @a[distance=..160]
playsound minecraft:entity.lightning_bolt.impact hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1.4 0.15
playsound minecraft:block.respawn_anchor.deplete hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.8 0.8 0.12
playsound minecraft:entity.evoker.cast_spell hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.6 0.6 0.1
playsound minecraft:block.amethyst_block.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.5 0.1
playsound minecraft:item.trident.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 0.6 2 0.05
effect give @n[tag=dke.raider,distance=..5] minecraft:glowing 1 0 true
# DPB mod 1.0: inscripcion pixelada con resplandor en el suelo donde aparece el mob (2,5 s) / ejecutor: marcador dke.rsb en el suelo / forzar: /function dke:force/wave_skip
dpbvfx sigil ~ ~ ~ c14cff 1.6 50
kill @s
