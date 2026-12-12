# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
particle cloud ~ ~-8 ~ 2 5 2 0.05 2 force @a[distance=..96]
execute positioned ~-4 0 ~-4 run effect give @a[dx=9,dy=128,dz=9,gamemode=!creative,gamemode=!spectator] levitation 2 2 true