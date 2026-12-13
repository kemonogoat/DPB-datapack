# DPB mod 1.0.26: revienta un cristal de torre de la Chaos Prison / ejecutor: cristal / forzar: /dpb skip towers
particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.8 0.3
kill @s
