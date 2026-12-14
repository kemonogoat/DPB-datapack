# DPB mod 1.0.69: ATAQUE FURIOUS EYE DASH | Prime (fase 3), FURIOUS | id 36
# DPB mod 1.0.69: ATAQUE que hace: EYE DASH con obsidiana llorosa, rastro de magma y 3 choques (creeper, creeper cargado, volcan) / ejecutor: dragon / forzar: /dpb attack furious_eye_dash
# Ultimate v216: FURIOUS EYE DASH: igual que EYE DASH (ojo, rueda, carga) pero con $fur dke.edh 1: obsidiana llorosa, rastro de magma y 3 choques (creeper, creeper cargado, volcan) / ejecutor: dragon / forzar: /function dke:force/furious_eye_dash
function dke:edh/start
scoreboard players set $fur dke.edh 1
playsound minecraft:entity.blaze.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.5
