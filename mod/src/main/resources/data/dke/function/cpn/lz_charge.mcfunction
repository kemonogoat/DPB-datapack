# DPB mod 1.0.17: a23: carga: solo sonidos, la energia la dibuja el mod desde lz_start / ejecutor: dragon / forzar: /function dke:force/cp/a23
execute if score $t dke.f1 matches 2 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.6
execute if score $t dke.f1 matches 12 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.1
