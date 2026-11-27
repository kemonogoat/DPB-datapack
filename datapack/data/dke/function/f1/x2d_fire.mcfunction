# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/fire
playsound minecraft:entity.blaze.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1xd,limit=1] eyes run function dke:f1/x2d_sh
