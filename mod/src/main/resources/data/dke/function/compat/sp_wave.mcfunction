# DPB mod 1.0.8: INVOCACION DE PRIME: al aparecer el dragon (qt 1976, sp_drop) onda expansiva gigante desde la fuente, como la
# de un dive (sin dive): primer obstaculo de Prime. Dano 16 a quien este en el suelo al pasar (se esquiva saltando).
# Ejecutor: global. Forzar: /dpb skip prime (o saltar el monologo)
execute in minecraft:the_end positioned 12 0 0 positioned over motion_blocking positioned 0 ~ 0 run dpbvfx divewave ~ ~ ~ d45cff 30 40 16
execute in minecraft:the_end positioned 12 0 0 positioned over motion_blocking positioned 0 ~ 0 run dpbvfx divewave ~ ~0.2 ~ ff4fd8 22 34
execute in minecraft:the_end run dpbvfx shake 2.2 40 fade
execute in minecraft:the_end positioned 0 64 0 run dpbvfx flash ~ ~2 ~ ffb7f2 26 14
execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:fx.dive.slam hostile @s ~ ~ ~ 2 0.7
execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:fx.blast.impact hostile @s ~ ~ ~ 2 0.6
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.generic.explode hostile @s ~ ~ ~ 2 0.5
