# DPB mod 1.0.69: parte de WIND BARRAGE (Chaos Prison)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/wind
scoreboard players set $s dke.f1 10
scoreboard players add $n dke.f1 1
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1t
execute positioned ~ ~1 ~ run function dke:f1/shoot_wind
function dke:f1/untag
execute if score $n dke.f1 matches 5.. run function dke:f1/atk_end
