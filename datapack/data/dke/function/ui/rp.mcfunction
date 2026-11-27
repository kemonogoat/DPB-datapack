# Ultimate v126: punto del circulo de aviso: runas moradas pegadas al suelo; en t=40..50 parpadea en blanco (momento de esquivar). Ejecutor: posicion sobre el suelo (ui/ring). Forzar: /function dke:force/ugly_impact
execute unless score $t dke.ui matches 40..50 run particle minecraft:dust{color:[0.6,0.15,0.9],scale:1.4} ~ ~0.15 ~ 0.05 0 0.05 0 1 force @a[distance=..96]
execute unless score $t dke.ui matches 40..50 run particle minecraft:enchant ~ ~0.4 ~ 0 0.3 0 0.6 1 force @a[distance=..96]
execute if score $t dke.ui matches 40..50 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.8} ~ ~0.15 ~ 0.05 0 0.05 0 1 force @a[distance=..96]
execute if score $t dke.ui matches 40..50 run particle minecraft:end_rod ~ ~0.5 ~ 0 0.2 0 0 1 force @a[distance=..96]
