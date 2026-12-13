# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/bolt
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1bolt","dke.f1boltc"]}
title @s actionbar {"text":">> Watch out! <<","color":"red"}
playsound minecraft:block.note_block.bell hostile @s ~ ~ ~ 1.4 0.6
particle minecraft:end_rod ~ ~0.2 ~ 0.5 0 0.5 0.01 3 force @s
