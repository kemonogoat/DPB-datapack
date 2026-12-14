# DPB mod 1.0.69: parte de ARROW SHOTGUN (torres)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/arrows
playsound minecraft:item.crossbow.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.8
execute positioned ~ ~1.5 ~ facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair] eyes run function dke:f1/hc_shotgun
