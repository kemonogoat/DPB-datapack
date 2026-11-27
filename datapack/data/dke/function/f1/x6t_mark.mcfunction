# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Ultimate v96: marca roja mas ancha (radio ~2,5) para que se vea la zona donde caen las flechas. Ejecutor: marker del punto. Forzar: /function dke:force/cp/t29
particle minecraft:dust{color:[1.0,0.15,0.15],scale:1.6} ~ ~0.1 ~ 1.6 0 1.6 0 10 force @a[distance=..96]
particle minecraft:crit ~ ~0.2 ~ 1.4 0.1 1.4 0.02 3 force @a[distance=..96]
