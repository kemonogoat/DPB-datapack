# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
summon minecraft:wither_skeleton ~ ~ ~ {Tags:["dke.f1wsk"],PersistenceRequired:1b,DeathLootTable:"minecraft:empty"}
particle minecraft:soul ~ ~1 ~ 0.4 0.8 0.4 0.03 20 force @a[distance=..96]
