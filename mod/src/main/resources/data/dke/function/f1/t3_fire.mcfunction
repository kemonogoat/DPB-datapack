# DPB mod 1.0.69: parte de TOWER EYES (torres)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/void
execute facing entity @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] feet positioned ^ ^ ^4 run function dke:crystals/launcher/fire
