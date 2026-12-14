# DPB mod 1.0.69: parte de TOWER SKULLS (torres)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/skull
scoreboard players add $n dke.f1 1
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1t
execute positioned ~ ~1 ~ facing 0 ~ 0 positioned ^ ^ ^4 run function dke:f1/shoot_skull_t
function dke:f1/untag
