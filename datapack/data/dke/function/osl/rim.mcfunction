# Ultimate v203: chispas en las 4 puntas de un cuadrado del disco (giran con el) / ejecutor: cuadrado del disco, en el centro, con su giro / forzar: /function dke:force/obsidian_slash
particle minecraft:dust{color:[0.55,0.1,0.85],scale:1.2} ^3.5 ^ ^3.5 0 0 0 0 1 force @a[distance=..96]
particle minecraft:dust{color:[0.55,0.1,0.85],scale:1.2} ^-3.5 ^ ^-3.5 0 0 0 0 1 force @a[distance=..96]
particle minecraft:electric_spark ^3.5 ^ ^-3.5 0 0 0 0 1 force @a[distance=..96]
particle minecraft:electric_spark ^-3.5 ^ ^3.5 0 0 0 0 1 force @a[distance=..96]
