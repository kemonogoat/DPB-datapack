# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/skull
playsound minecraft:entity.wither.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1.2
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1xt,limit=1] eyes rotated ~-24 ~ run function dke:f1/sk_s
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1xt,limit=1] eyes rotated ~-12 ~ run function dke:f1/sk_s
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1xt,limit=1] eyes run function dke:f1/sk_s
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1xt,limit=1] eyes rotated ~12 ~ run function dke:f1/sk_s
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1xt,limit=1] eyes rotated ~24 ~ run function dke:f1/sk_s
