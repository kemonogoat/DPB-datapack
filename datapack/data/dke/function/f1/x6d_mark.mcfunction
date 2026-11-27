# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
particle minecraft:dust{color:[1.0,0.15,0.15],scale:1.6} ~ ~0.1 ~ 0.5 0 0.5 0 5 force @a[distance=..96]
particle minecraft:crit ~ ~0.2 ~ 0.4 0.1 0.4 0.02 2 force @a[distance=..96]
