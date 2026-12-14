# DPB mod 1.0.69: parte de WITHER STREAM (Chaos Prison)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/skull
scoreboard players set $s dke.f1 4
scoreboard players add $n dke.f1 1
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.f1t
execute positioned ~ ~1 ~ run function dke:f1/shoot_skull_d
# v39: cada 10 calaveras, escopeta de 5 calaveras dispersas (como las torres)
scoreboard players operation $m3 dke.f1 = $n dke.f1
scoreboard players operation $m3 dke.f1 %= $10 dke.f1
execute if score $m3 dke.f1 matches 0 run function dke:f1/d_shotgun
function dke:f1/untag
execute if score $n dke.f1 matches 40.. run function dke:f1/atk_end
