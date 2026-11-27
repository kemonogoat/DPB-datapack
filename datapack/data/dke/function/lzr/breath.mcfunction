# Ultimate v100: carga del aliento en la boca del dragon: portal que converge, aliento y polvo del color de la ronda (blanco, morado, rojo). Ejecutor: dragon, en la boca. Forzar: /function dke:force/blast
particle minecraft:portal ~ ~ ~ 0 0 0 1.2 6 force @a[distance=..96]
execute if score $m dke.lzr matches 0 run particle minecraft:dragon_breath ~ ~ ~ 0.6 0.6 0.6 0.01 2 force @a[distance=..96]
execute if score $rep dke.lzr matches 1 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.5} ~ ~ ~ 0.4 0.4 0.4 0 2 force @a[distance=..96]
execute if score $rep dke.lzr matches 2 run particle minecraft:dust{color:[0.78,0.3,1.0],scale:1.6} ~ ~ ~ 0.4 0.4 0.4 0 2 force @a[distance=..96]
execute if score $rep dke.lzr matches 3 run particle minecraft:dust{color:[1.0,0.3,0.1],scale:1.8} ~ ~ ~ 0.4 0.4 0.4 0 2 force @a[distance=..96]
execute if score $rep dke.lzr matches 3 run particle minecraft:small_flame ~ ~ ~ 0.5 0.5 0.5 0.02 2 force @a[distance=..96]
execute if score $bp dke.lzr matches 11.. run particle minecraft:end_rod ~ ~ ~ 0.3 0.3 0.3 0.04 2 force @a[distance=..96]
