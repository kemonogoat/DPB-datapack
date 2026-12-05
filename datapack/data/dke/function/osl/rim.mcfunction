# Ultimate v206: OBSIDIAN DISK 25 % mas grande (8.75 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v203: chispas en las 4 puntas de un cuadrado del disco (giran con el) / ejecutor: cuadrado del disco, en el centro, con su giro / forzar: /function dke:force/obsidian_disk
particle minecraft:dust{color:[0.55,0.1,0.85],scale:1.2} ^4.375 ^ ^4.375 0 0 0 0 1 force @a[distance=..96]
particle minecraft:dust{color:[0.55,0.1,0.85],scale:1.2} ^-4.375 ^ ^-4.375 0 0 0 0 1 force @a[distance=..96]
particle minecraft:electric_spark ^4.375 ^ ^-4.375 0 0 0 0 1 force @a[distance=..96]
particle minecraft:electric_spark ^-4.375 ^ ^4.375 0 0 0 0 1 force @a[distance=..96]
