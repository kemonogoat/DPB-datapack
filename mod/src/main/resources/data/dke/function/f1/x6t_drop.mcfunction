# Ultimate v96: cada flecha cae en un punto al azar hasta 2,5 bloques del centro de la marca (antes todas en el centro). Ejecutor: marker del punto. Forzar: /function dke:force/cp/t29
playsound minecraft:entity.arrow.shoot hostile @a[predicate=dke:dragon_lair,distance=..40] ~ ~ ~ 0.5 1.4
execute store result storage dke:f1 xa.dx double 0.1 run random value -25..25
execute store result storage dke:f1 xa.dz double 0.1 run random value -25..25
function dke:f1/x6t_drop2 with storage dke:f1 xa
