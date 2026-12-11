# DPB mod 1.0.17: LASER DE BARRIDO con el mod (magenta, como el DEATHSTRIKE, con impacto pixelado en el suelo): carga (1 s): solo sonidos, la energia la dibuja el mod desde lc_start / ejecutor: cristal de la torre / forzar: /function dke:force/cp/t31
execute if score $tt dke.f1 matches 2 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.6
execute if score $tt dke.f1 matches 12 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.1
