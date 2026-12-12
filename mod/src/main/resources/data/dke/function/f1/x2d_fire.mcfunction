# DPB mod 1.0.16: sin llamas en la boca: lanza atomos / ejecutor: dragon / forzar: /function dke:force/cp/a2
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
playsound minecraft:item.firecharge.use hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.8
playsound minecraft:entity.blaze.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.5 1.4
playsound minecraft:entity.blaze.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1xd,limit=1] eyes run function dke:f1/x2d_sh
